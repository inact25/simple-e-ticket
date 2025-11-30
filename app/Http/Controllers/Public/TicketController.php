<?php

namespace App\Http\Controllers\Public;

use App\Http\Controllers\Controller;
use App\Models\Ticket;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use ReCaptcha\ReCaptcha;

class TicketController extends Controller
{
    public function create()
    {
        return view('report');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'phone' => 'nullable|string|max:20',
            'subject' => 'required|string|max:255',
            'report' => 'required|string',
            'image' => 'nullable|image|max:5120',
            'g-recaptcha-response' => 'required',
        ], [
            'g-recaptcha-response.required' => 'Please complete the reCAPTCHA verification.',
        ]);

        $recaptcha = new ReCaptcha(env('RECAPTCHA_SECRET_KEY'));
        $resp = $recaptcha->verify($request->input('g-recaptcha-response'), $request->ip());
        
        if (!$resp->isSuccess()) {
            return back()->withErrors(['g-recaptcha-response' => 'reCAPTCHA verification failed. Please try again.'])->withInput();
        }

        $imagePath = null;
        if ($request->hasFile('image')) {
            $imagePath = $request->file('image')->store('tickets', 'public');
        }

        $ticket = Ticket::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'] ?? null,
            'subject' => $validated['subject'],
            'report' => $validated['report'],
            'image_path' => $imagePath,
            'status' => 'new',
        ]);

        return view('thank-you', ['ticket' => $ticket]);
    }
}
