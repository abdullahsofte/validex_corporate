@extends('admins.layouts.master')
@section('title', 'Dashboard')

@section('content')
    <div class="row mb-2">
        <div class="col-md-5">
            <label for="start">Start Date</label>
            <input type="date" class="form-control" name="start" id="start">
        </div>
        <div class="col-md-5">
            <label for="end">End Date</label>
            <input type="date" class="form-control" name="end" id="end">
        </div>
        <div class="col-md-2">
            <br>
            <button type="button" onclick="dateSearching()" class="btn btn-info">Search</button>
        </div>
    </div>
    <div class="content-body" id="dashboard-analytics"></div>


@endsection


@push('css')
    <link rel="stylesheet" type="text/css"
        href="{{ asset('backends/app-assets/vendors/css/pickers/flatpickr/flatpickr.min.css') }}">
@endpush
@push('js')
    <script src="{{ asset('backends/app-assets/vendors/js/pickers/flatpickr/flatpickr.min.js') }}"></script>

    <script>
        function loadBrandSection() {
            $.ajax({
                url: "{{ route('admin.dashboard.analytics') }}",
                type: 'GET',
                success: function(view) {
                    $("#dashboard-analytics").html(view);
                    if (typeof feather !== 'undefined') {
                        feather.replace();
                    }
                },
                error: function(err) {
                    console.log('Error:', err);
                }
            });
        }

        loadBrandSection();
    </script>


    <script>
        function dateSearching() {

            start = $("#start").val();
            end = $("#end").val();
            url = "{{ route('admin.dashboard.analytics') }}" + '?start=' + start + '&end=' + end;

            $.ajax({
                url: url,
                type: 'GET',
                success: function(view) {
                    $("#dashboard-analytics").html(view);
                    if (typeof feather !== 'undefined') {
                        feather.replace();
                    }
                },
                error: function(err) {
                    console.log('Error:', err);
                }
            });
        }
    </script>
@endpush
