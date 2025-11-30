<?php

namespace App\Observers;

use App\Models\Ticket;
use App\Notifications\TicketStatusChangedNotification;
use Illuminate\Support\Facades\Notification;

class TicketObserver
{
    public function updated(Ticket $ticket): void
    {
        if ($ticket->isDirty('status')) {
            $oldStatus = $ticket->getOriginal('status');
            
            Notification::route('mail', $ticket->email)
                ->notify(new TicketStatusChangedNotification($ticket, $oldStatus));
        }
    }
}
