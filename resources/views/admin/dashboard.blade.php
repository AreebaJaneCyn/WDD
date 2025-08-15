@extends('admin.layout')
@section('title', 'Dashboard')
@section('content')
    <div class="container-xxl flex-grow-1 container-p-y">
        <div class="row">

            <div class="col-lg-6 col-md-12 col-6 mb-4">
                <a href="{{route('admin.users')}}">
                    <div class="card btn-info">
                        <div class="card-body">
                            <div class="card-title d-flex align-items-start justify-content-between">
                                <div class="avatar flex-shrink-0">
                                    <i class="bx bx-user"></i>
                                </div>
                                <div class="dropdown">
                                </div>
                            </div>
                            <span class="fw-semibold d-block mb-1">Users</span>
                            <h3 class="card-title mb-2">{{$users}}</h3>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-6 col-md-12 col-6 mb-4">
                <a href="{{route('admin.manufacturers')}}">
                    <div class="card btn-secondary">
                        <div class="card-body">
                            <div class="card-title d-flex align-items-start justify-content-between">
                                <div class="avatar flex-shrink-0">
                                    <i class="bx bx-building-house"></i>
                                </div>
                                <div class="dropdown">
                                </div>
                            </div>
                            <span>Manufacturers</span>
                            <h3 class="card-title text-nowrap mb-1">{{$manufacturers}}</h3>
                        </div>
                    </div>
                </a>
            </div>
            
            <div class="col-lg-6 col-md-12 col-6 mb-4">
                <a href="{{route('admin.users')}}?type=subscribers">
                    <div class="card btn-success">
                        <div class="card-body">
                            <div class="card-title d-flex align-items-start justify-content-between">
                                <div class="avatar flex-shrink-0">
                                    <i class="bx bx-user"></i>
                                </div>
                                <div class="dropdown">
                                </div>
                            </div>
                            <span>Subscribers</span>
                            <h3 class="card-title text-nowrap mb-1">{{$subscribers}}</h3>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-6 col-md-12 col-6 mb-4">
                <a href="{{route('admin.users')}}?type=cancelled">
                    <div class="card btn-warning">
                        <div class="card-body">
                            <div class="card-title d-flex align-items-start justify-content-between">
                                <div class="avatar flex-shrink-0">
                                    <i class="bx bx-user"></i>
                                </div>
                                <div class="dropdown">
                                </div>
                            </div>
                            <span>Cancelled Subscriptions</span>
                            <h3 class="card-title text-nowrap mb-1">{{$cancelledSubscriptions}}</h3>
                        </div>
                    </div>
                </a>
            </div>
            {{-- <div class="col-lg-6 col-md-12 col-6 mb-4">
                <div class="card btn-primary">
                    <div class="card-body">
                        <div class="card-title d-flex align-items-start justify-content-between">
                            <div class="avatar flex-shrink-0">
                                <i class="bx bx-dollar"></i>
                            </div>
                            <div class="dropdown">
                            </div>
                        </div>
                        <span>Revenue</span>
                        <h3 class="card-title text-nowrap mb-1">{{$revenue}}</h3>
                    </div>
                </div>
            </div> --}}

        </div>

    </div>
@endsection
