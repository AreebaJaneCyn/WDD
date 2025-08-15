@extends('admin.layout')
@section('title', 'Site Setting')
@section('content')
    <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1>Setting Form</h1>
                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Home</a></li>
                            <li class="breadcrumb-item active">Setting</li>
                        </ol>
                    </div>
                </div>
            </div><!-- /.container-fluid -->
        </section>
        <!-- /.content-header -->

        <section class="content">
            <div class="container-fluid">
                <div class="row">
                    <!-- left column -->
                    <div class="col-md-12">
                        <!-- general form elements -->
                        <div class="card card-primary">
                            <div class="card-header">
                                <h3 class="card-title">Site Settings</h3>
                            </div>
                            <form class="category-form" method="post" action="{{ route('admin.setting') }}"
                                  enctype="multipart/form-data">
                                @csrf
                                <div class="card-body">
                                    <div class="row">

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label for="name">Site Title</label>
                                                <input type="text" class="form-control" name="title" id="name"
                                                       value="{{ $content->title ?? '' }}" placeholder="site title" required>
                                            </div>

                                            <div class="form-group">
                                                <label for="name">Email</label>
                                                <input type="email" class="form-control" name="email" id="email"
                                                       value="{{ $content->email ?? '' }}" placeholder="email" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="name">Phone </label>
                                                <input type="text" class="form-control" name="phone" id="name"
                                                    value="{{ $content->phone ?? '' }}" placeholder="Phone Number" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="name">Address</label>
                                                <input type="text" class="form-control" name="address" id="address" value="{{ $content->address ?? '' }}">
                                            </div>
                                            {{--<div class="form-group">
                                                <label for="name">Stripe API KEY</label>
                                                <input class="form-control" name="stripe_api_key" id="stripe_api_key" value="{{ $content->stripe_api_key ?? '' }}">
                                            </div>
                                            <div class="form-group">
                                                <label for="name">PayPal Client ID</label>
                                                <input class="form-control" name="paypal_api_key" id="paypal_api_key" value="{{ $content->paypal_api_key ?? '' }}">
                                            </div>--}}
                                        </div>

                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label for="name">Facebook</label>
                                                <input type="url" class="form-control" name="facebook" id="facebook"
                                                       value="{{ $content->facebook ?? '' }}" placeholder="Facebook">
                                            </div>
                                            <div class="form-group">
                                                <label for="name">Twitter</label>
                                                <input type="text" class="form-control" name="twitter" id="twitter"
                                                       value="{{ $content->twitter ?? '' }}" placeholder="Twitter">
                                            </div>

                                            <div class="form-group">
                                                <label for="name">Instagram</label>
                                                <input type="text" class="form-control" name="instagram" id="instagram"
                                                       value="{{ $content->instagram ?? '' }}" placeholder="Instagram">
                                            </div>
                                            <div class="form-group">
                                                <label for="commission">Commission</label>
                                                <input type="text" step="0.01" class="form-control numberField" name="commission" id="commission"
                                                       value="{{ $content->commission ?? '' }}" placeholder="Commission">
                                            </div>
                                            {{--<div class="form-group">
                                                <label for="name">Stripe Secret Key</label>
                                                <input type="text" class="form-control" name="stripe_secret_key" id="stripe_secret_key" value="{{ $content->stripe_secret_key ?? '' }}">
                                            </div>
                                            <div class="form-group">
                                                <label for="name">PayPal Secret</label>
                                                <input type="text" class="form-control" name="paypal_secret_key" id="paypal_secret_key" value="{{ $content->paypal_secret_key ?? '' }}">
                                            </div>--}}
                                            <div class="form-group">
                                                <label for="name">Logo</label>
                                                <div class="input-group-btn">
                                                    <div class="image-upload">
                                                        <img src="{{ isset($content->logo) ? asset($content->logo) : asset('admin/dist/img/placeholder.png') }}"
                                                             class="img-responsive" width="100px" height="100px">
                                                        <div class="file-btn mt-4">
                                                            <input type="file" id="logo" name="logo" accept=".jpg,.png">
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                    <div class="card-footer">
                                        <button type="submit" onclick="validateinputs()" class="btn btn-primary">Submit</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                        <!-- /.card -->
                    </div>
                </div>
            </div>
        </section>
    </div>
@endsection
