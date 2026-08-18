<?php

namespace App\Interfaces;

interface DashboardInterface
{

    public function products();

    public function categories();

    public function brands();

    public function blogs();

    public function industries();

    public function services();

    public function projects();

    public function contactEnquiries();

    public function serviceRequests();
}
