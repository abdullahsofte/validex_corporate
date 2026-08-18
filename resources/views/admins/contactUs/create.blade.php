@extends('admins.layouts.master')
@section('title', 'Contact Entry Create')
@section('content')
    <div class="row mb-1">
        <div class="col-8">
            <h2 class="content-header-title float-left mb-0">Contact Entry Create</h2>
        </div>
        <div class="col-4 d-flex flex-row-reverse">
            <a class="btn btn-primary btn-round btn-sm " href="{{ route('admin.contactUs.index') }}">List View</a>
        </div>
    </div>

    <div class="content-body">
        <div class="row" id="basic-table">
            <div class="col-12">
                <div class="card">
                    <div class="card-body">
                        <form class="row" id="ajax_form" action="{{ route('admin.contactUs.store') }}" method="POST">
                            @csrf
                            <div class="col-md-4 col-sm-6 form-group">
                                <strong>Name</strong>
                                <input type="text" class="form-control custom-input" name="name"
                                    required placeholder="Full Name" />
                                @if ($errors->has('name'))
                                    <span class="error">{{ $errors->first('name') }}</span>
                                @endif
                            </div>

                            <div class="col-md-4 col-sm-6 form-group">
                                <strong>Phone</strong>
                                <input type="text" class="form-control custom-input" name="phone"
                                    required placeholder="Phone Number" />
                                @if ($errors->has('phone'))
                                    <span class="error">{{ $errors->first('phone') }}</span>
                                @endif
                            </div>

                            <div class="col-md-4 col-sm-6 form-group">
                                <strong>Email</strong>
                                <input type="email" class="form-control custom-input" name="email"
                                    required placeholder="Email Address" />
                                @if ($errors->has('email'))
                                    <span class="error">{{ $errors->first('email') }}</span>
                                @endif
                            </div>

                            <div class="col-md-12 form-group">
                                <strong>Subject</strong>
                                <input type="text" class="form-control custom-input" name="subject"
                                    required placeholder="Subject" />
                                @if ($errors->has('subject'))
                                    <span class="error">{{ $errors->first('subject') }}</span>
                                @endif
                            </div>

                            <div class="col-md-12 form-group">
                                <strong>Message</strong>
                                <textarea class="form-control custom-input" name="message" rows="5"
                                    required placeholder="Message"></textarea>
                                @if ($errors->has('message'))
                                    <span class="error">{{ $errors->first('message') }}</span>
                                @endif
                            </div>

                            <div class="col-12 d-flex flex-row-reverse">
                                <button class="btn btn-primary btn-icon" id="save-btn" type="submit">
                                    <i data-feather='save'></i> Save
                                </button>
                                <button class="btn btn-warning btn-icon mr-1" type="reset">
                                    <i data-feather='refresh-ccw'></i> Reset
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div> <!-- end col -->
        </div>
    </div>
@endsection
