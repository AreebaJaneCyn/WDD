@extends('admin.layout')
@section('title', "Product Detail")
@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
    <div class="row">
        <!-- Inline text elements -->
        <div class="col">
            <div class="card mb-4">
                <h5 class="card-header">Product Detail</h5>
                <div class="card-body">
                    <table class="table table-borderless">
                        <tbody>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Name</small></td>
                            <td class="py-3">
                                <p class="mb-0">{{$product->name}}</p>
                            </td>
                        </tr>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Manufacturer</small></td>
                            <td class="py-3">
                                <p class="mb-0">{{$product->manufacturer->name}}</p>
                            </td>
                        </tr>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Warranty Card Number</small></td>
                            <td class="py-3">
                                <p class="mb-0">#{{$product->warranty_card_number}}</p>
                            </td>
                        </tr>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Purchase Date</small></td>
                            <td class="py-3">
                                <p class="mb-0">{{$product->purchase_date}}</p>
                            </td>
                        </tr>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Expiry Date</small></td>
                            <td class="py-3">
                                <p class="mb-0">{{$product->expiry_date}}</p>
                            </td>
                        </tr>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Description</small></td>
                            <td class="py-3">
                                <p class="mb-0"><small>{{$product->description}}</small></p>
                            </td>
                        </tr>
                        <tr>
                            <td class="align-middle"><small class="text-light fw-semibold">Images</small></td>
                            <td class="py-3">
                                @foreach($product->userProductImages as $image)
                                    <img src="{{$image->file_path}}" width="50" height="50">
                                    <img style="margin-left: 10px" src="{{$image->file_path}}" width="50" height="50">
                                @endforeach
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    </div>
@endsection