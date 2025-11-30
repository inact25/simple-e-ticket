<?php

namespace App\Notifications;

use App\Models\Ticket;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class TicketStatusChangedNotification extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        public Ticket $ticket,
        public string $oldStatus
    ) {}

    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $statusLabels = [
            'new' => 'New',
            'in_progress' => 'In Progress',
            'resolved' => 'Resolved',
            'closed' => 'Closed',
        ];

        return (new MailMessage)
            ->subject('Ticket #' . $this->ticket->id . ' - ' . $this->ticket->subject)
            ->greeting('Hello ' . $this->ticket->name . ',')
            ->line('Your support ticket status has been updated.')
            ->line('**Ticket ID:** #' . $this->ticket->id)
            ->line('**Subject:** ' . $this->ticket->subject)
            ->line('**Previous Status:** ' . ($statusLabels[$this->oldStatus] ?? $this->oldStatus))
            ->line('**Current Status:** ' . ($statusLabels[$this->ticket->status] ?? $this->ticket->status))
            ->line('We will continue to keep you updated on any progress.')
            ->line('Thank you for your patience!');
    }
}
