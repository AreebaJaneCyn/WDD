@extends('admin.layout')
@section('title', 'Manufacturers')
@section('css')
    <link href="https://cdn.datatables.net/1.10.16/css/jquery.dataTables.min.css" rel="stylesheet">
@endsection
@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
        <div class="row">
            <div class="col-md-7"><h4 class="fw-bold py-3 mb-4">Manufacturers</h4></div>
            <div class="col-md-5" style="justify-content:flex-end !important;">
                <button type="button" class="btn btn-primary" id="addManufac">Add Manufacturer</button>
                <a href="javascript:;" class="btn btn-primary" id="importManufac" style="margin-left:10px">Import Manufacturer</a>
            </div>
        </div>
        <div class="col-xl-12">
            <div class="card">
                <div class="card-body">
                    <div class="table-responsive text-nowrap">
                        <table class="table table-striped" id="tableData">
                            <thead>
                            <tr>
                                <th>Sr.</th>
                                <th>Logo</th>
                                <th>Name</th>
                                <th>Affiliated</th>
                                <th>Web Url</th>
                                <th>Actions</th>
                            </tr>
                            </thead>
                            <tbody class="table-border-bottom-0">

                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="manufacModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="manufacModalTitle">Add Manufacturer</h5>
                    <button
                            type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close"></button>
                </div>
                <form method="post" action="{{route('admin.addManufacturer')}}" id="manufacForm" enctype="multipart/form-data">
                    @csrf
                    <div class="modal-body">
                        <div class="row">
                            <div class="col mb-3">
                                <label for="nameBasic" class="form-label">Name</label>
                                <input type="text" id="manufacName" name="name" class="form-control" placeholder="Enter Name" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col mb-3">
                                <label for="nameBasic" class="form-label">Web URL</label>
                                <input type="text" id="manufacWebUrl" name="web_url" class="form-control" placeholder="Web URL" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col mb-3">
                                <label for="nameBasic" class="form-label">Warranty URL</label>
                                <input type="text" id="manufacWarrantyUrl" name="warranty_claim_url" class="form-control" placeholder="Warranty URL" />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col mb-3">
                                <label for="nameBasic" class="form-label">Logo</label>
                                <input type="file" id="manufacImage" name="image" class="form-control" />
                            </div>
                        </div>

                    </div>
                    <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                        Close
                    </button>
                    <button type="submit" class="btn btn-primary">Submit</button>
                </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="importModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="">Import Manufacturers Data</h5>
                    <button
                            type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close"></button>
                </div>
                <form method="post" action="{{route('admin.import.excel')}}" id="importDataForm" enctype="multipart/form-data">
                    @csrf
                    <div class="modal-body">
                        

                        <div class="row">
                            <div class="col mb-3">
                                <label for="nameBasic" class="form-label">Upload File</label>
                                <input type="file" name="file" class="form-control" accept=".xlsx, .xls">
                            </div>
                        </div>

                    </div>
                    <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                        Close
                    </button>
                    <button type="submit" class="btn btn-primary">Submit</button>
                </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="confirmModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Confirmation</h5>
                    <button
                            type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close"
                    ></button>
                </div>
                <div class="modal-body">
                    <p>Are you sure you want to delete this ?</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                        Close
                    </button>
                    <button class="btn btn-primary" id="ok_delete" name="ok_delete">
                        Delete
                    </button>
                </div>
            </div>
        </div>
    </div>

@endsection
@section('script')

    <script>
        $(document).ready(function () {
            var DataTable = $("#tableData").DataTable({
                dom: "Blfrtip",
                buttons: [{
                    extend: "copy",
                    className: "btn-sm"
                }, {
                    extend: "csv",
                    className: "btn-sm"
                }, {
                    extend: "excel",
                    className: "btn-sm"
                }, {
                    extend: "pdfHtml5",
                    className: "btn-sm"
                }, {
                    extend: "print",
                    className: "btn-sm"
                }],
                responsive: true,
                processing: true,
                serverSide: true,
                pageLength: 10,
                order: [[2, 'asc']],
                ajax: {
                    url: `{{route('admin.manufacturers')}}`,
                },
                columns: [

                    { data: 'DT_RowIndex', name: 'DT_RowIndex' },
                    {data: 'logo', name: 'logo', orderable: false},
                    {data: 'name', name: 'name'},
                    {data: 'is_affiliated', name: 'is_affiliated'},
                    {data: 'web_url', name: 'web_url'},
                    {data: 'action', name: 'action', orderable: false}
                ]

            });
            var delete_id;
            $(document,this).on('click','.deleteRecord',function(){
                delete_id = $(this).data('id');
                $('#confirmModal').modal('show');
            });
            $(document).on('click','#ok_delete',function(){
                $.ajax({
                    url:`{{url('admin/manufacturer/destroy')}}/${delete_id}`,
                    type:'post',
                    data:{
                        id:delete_id,
                        "_method": 'DELETE',
                    },
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    beforeSend: function(){
                        $('#ok_delete').text('Deleting...');
                        $('#ok_delete').attr("disabled",true);
                    },
                    success: function (data) {
                        DataTable.ajax.reload();
                        $('#ok_delete').text('Delete');
                        $('#ok_delete').attr("disabled",false);
                        $('#confirmModal').modal('hide');
                        if(data==0) {
                            toastr.error('Oops! Something went wrong');
                        }else{
                            toastr.success('Record Deleted Successfully');
                        }
                    }
                })
            });

            $(document).on('click', '.editRecord', function (){
                var recordId = $(this).data('id');
                $.ajax({
                    type: 'GET',
                    url: '{{route("admin.manufacturerById", '')}}/'+recordId,
                    success: function (response){
                        if(response.status){
                            $("#manufacModalTitle").text('Edit Manufacturer');
                            $("#manufacForm").attr('action', "{{route('admin.editManufacturer', '')}}/"+recordId);
                            $("#manufacName").val(response.data.name);
                            $("#manufacWebUrl").val(response.data.web_url);
                            $("#manufacWarrantyUrl").val(response.data.warranty_claim_url);
                            $("#manufacModal").modal('show');
                        }else{
                            toastr.error('Oops! Something went wrong');
                        }
                    }
                })
            });
            $("#addManufac").on('click', function () {
                $("#manufacModalTitle").text('Add Manufacturer');
                $("#manufacForm").attr('action', "{{route('admin.addManufacturer')}}");
                $("#manufacName").val('');
                $("#manufacWebUrl").val('');
                $("#manufacWarrantyUrl").val('');
                $("#manufacImage").val('');
                $("#manufacModal").modal('show');
            });

            $("#importManufac").on('click', function(){
                $("#importModal").modal('show');
            })

            $(document).ready(function (){
               $("body").on('click', '.updateAffiliation', function (){
                   let id = $(this).data('id');
                   $.ajax({
                       url:`{{route('admin.updateAffiliation', '')}}/${id}`,
                       type:'post',
                       headers: {
                           'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                       },
                       success: function (data) {
                           DataTable.ajax.reload();
                           if(data==0) {
                               toastr.error('Oops! Something went wrong');
                           }else{
                               toastr.success('Record Updated Successfully');
                           }
                       }
                   })
               })
            });
        })
    </script>

@endsection