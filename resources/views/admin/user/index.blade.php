@extends('admin.layout')
@section('title', 'Users')
@section('css')
    <link href="https://cdn.datatables.net/1.10.16/css/jquery.dataTables.min.css" rel="stylesheet">
@endsection
@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
        <div class="row">
            <div class="col-md-9"><h4 class="fw-bold py-3 mb-4">Users</h4></div>

        </div>
        <div class="col-xl-12">
            <div class="card">
                <div class="card-body">
                    <div class="table-responsive text-nowrap">
                        <table class="table table-striped" id="tableData">
                            <thead>
                            <tr>
                                <th>Sr.</th>
                                <th>Image</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Subscriber</th>
                                <th>Free Subscribe</th>
                                <th>Plan</th>
                                <th>Source</th>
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
                order: [[0, 'desc']],
                ajax: {
                    url: `{{route('admin.users')}}?type={{request()->get('type')}}`,
                },
                columns: [

                    { data: 'DT_RowIndex', name: 'DT_RowIndex' },
                    {data: 'image', name: 'image', orderable: false},
                    {data: 'name', name: 'name'},
                    {data: 'email', name: 'email'},
                    {data: 'subscriber', name: 'subscriber'},
                    {data: 'is_free', name: 'is_free'},
                    {data: 'plan', name: 'plan'},
                    {data: 'source', name: 'source'},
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
                    url:`{{url('admin/user/destroy')}}/${delete_id}`,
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

            $(document).on('click','.freeUser',function(){
                $.ajax({
                    url:`{{url('admin/user/update-to-free')}}`,
                    type:'post',
                    data:{
                        id: $(this).data('id'),
                    },
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    success: function (data) {
                        DataTable.ajax.reload();
                        toastr.success('Record Updated Successfully');
                    }
                })
            });
        })
    </script>

@endsection