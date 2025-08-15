<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Manufacturer;
use Illuminate\Http\Request;

class ManufacturerController extends Controller
{
    public function index(){
        try {
            if (request()->ajax()) {
                return datatables()->of(Manufacturer::orderBy('id', 'desc')->get())
                    ->addIndexColumn()
                    ->addColumn('web_url', function ($data){
                        return '<a target="_blank" href="'.$data->web_url.'" class="btn btn-dark btn-sm">Visit Web</a>';
                    })
                    ->addColumn('logo', function ($data){
                        $image = asset('images/placeholder.png');
                        if ($data->logo != null){
                            $image = $data->logo;
                        }
                        return '<img src="'.$image.'" alt="Avatar" class="rounded-circle" width="35" height="35"/>';
                    })
                    ->editCOlumn('is_affiliated', function ($data){
                        if($data->is_affiliated == 1) {
                            return '<button data-id="'.$data->id.'" title="Click to update" class="btn btn-success btn-sm updateAffiliation">Yes</a>';
                        }else{
                            return '<button data-id="'.$data->id.'" title="Click to update" class="btn btn-secondary btn-sm updateAffiliation">No</a>';
                        }
                    })
                    ->addColumn('action', function ($data) {
                        return '
                            <button class="btn btn-sm btn-info editRecord" title="Edit" data-id="'.$data->id.'"><i class="bx bx-edit-alt me-1"></i> Edit</button>&nbsp;
                            <button class="btn btn-sm btn-warning deleteRecord" title="Delete" data-id="'.$data->id.'"><i class="bx bx-trash me-1"></i> Delete</button>&nbsp;';


                    })->rawColumns(['web_url', 'logo', 'action', 'is_affiliated'])->make(true);
            }
        } catch (\Exception $ex) {
            return redirect('dashboard')->with('error', $ex->getMessage());
        }
        return view('admin.manufacturer.index');

    }

    public function add(Request $request)
    {
        if ($request->method() == 'POST') {
            $validator = $this->validateRequest($request, [
                'name' => 'required'
            ]);
            if ($validator['status'] === false) {
                return redirect()->back()->withErrors($validator['errors'])->withInput();
            }

            if ($request->hasFile('image')) {
                $filePath = $this->uploadFile($request->file('image'));
            }

            Manufacturer::create([
                'name' => $request->input('name'),
                'is_affiliated' => $request->input('is_affiliated'),
                'web_url' => $request->input('web_url'),
                'warranty_claim_url' => $request->input('warranty_claim_url'),
                'logo' => $filePath ?? '',
            ]);
            return redirect()->back()->with('success', 'Manufacturer Added Successfully');
        }
        return view('admin.manufacturer.add');
    }

    public function edit(Request $request, $id){
        $manufacturer = Manufacturer::findOrFail($id);
        if ($request->method() == 'POST'){
            $validator = $this->validateRequest($request, [
                'name' => 'required'
            ]);
            if ($validator['status'] === false) {
                return redirect()->back()->withErrors($validator['errors'])->withInput();
            }

            $manufacturer->name = $request->input('name');
            $manufacturer->is_affiliated = $request->input('is_affiliated');
            $manufacturer->web_url = $request->input('web_url');
            $manufacturer->warranty_claim_url = $request->input('warranty_claim_url');
            if ($request->hasFile('image')) {
                $filePath = $this->uploadFile($request->file('image'));
                $manufacturer->logo = $filePath;
            }
            $manufacturer->save();

            return redirect()->back()->with('success', 'Manufacturer Updated Successfully');
        }
        return view('');
    }

    public function destroy(Request $request, $id){
        $data = Manufacturer::find($id);
        if ($data){
            $data->delete();
            return true;
        }
        return false;
    }

    public function manufacturerById(Request $request, $id){
        $data = Manufacturer::find($id);
        if ($data != null){
            return array('status' => true, 'data' => $data);
        }
        return array('status' => false);
    }

    public function updateAffiliation(Request $request, $id){
        $data = Manufacturer::find($id);
        if ($data != null){
            $data->is_affiliated = $data->is_affiliated == 0 ? 1 : 0;
            $data->save();
            return true;
        }
        return false;
    }
}
