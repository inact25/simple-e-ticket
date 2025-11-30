<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thank You - {{ config('app.name') }}</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">
    <div class="min-h-screen flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8">
        <div class="max-w-2xl w-full space-y-8 bg-white p-8 rounded-lg shadow-md">
            <div class="text-center">
                <div class="mx-auto flex items-center justify-center h-16 w-16 rounded-full bg-green-100">
                    <svg class="h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                </div>
                
                <h2 class="mt-6 text-3xl font-extrabold text-gray-900">
                    Thank You!
                </h2>
                
                <p class="mt-2 text-lg text-gray-600">
                    Your ticket has been submitted successfully.
                </p>
                
                <div class="mt-6 bg-gray-50 px-4 py-5 rounded-md space-y-3">
                    <div>
                        <p class="text-sm text-gray-700">
                            <strong>Ticket Reference:</strong> <span class="font-mono">#{{ $ticket->id }}</span>
                        </p>
                    </div>
                    <div>
                        <p class="text-sm text-gray-700">
                            <strong>Subject:</strong> {{ $ticket->subject }}
                        </p>
                    </div>
                    <div class="pt-2 border-t border-gray-200">
                        <p class="text-sm text-gray-600">
                            We've sent a confirmation to <strong>{{ $ticket->email }}</strong>
                        </p>
                        <p class="mt-2 text-sm text-gray-600">
                            Our support team will review your ticket and get back to you soon.
                            You'll receive email notifications when there are updates on your ticket.
                        </p>
                    </div>
                </div>

                <div class="mt-8">
                    <a 
                        href="{{ route('tickets.create') }}"
                        class="inline-flex items-center px-6 py-3 border border-transparent text-base font-medium rounded-md text-white bg-indigo-600 hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500">
                        Submit Another Ticket
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
