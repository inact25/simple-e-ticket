<?php

namespace App\Filament\Widgets;

use App\Models\Ticket;
use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;

class TicketStatsOverview extends BaseWidget
{
    protected function getStats(): array
    {
        return [
            Stat::make('Total Tickets', Ticket::count())
                ->description('All time')
                ->descriptionIcon('heroicon-m-ticket')
                ->color('primary'),
            
            Stat::make('New Tickets', Ticket::where('status', 'new')->count())
                ->description('Awaiting review')
                ->descriptionIcon('heroicon-m-inbox')
                ->color('danger'),
            
            Stat::make('In Progress', Ticket::where('status', 'in_progress')->count())
                ->description('Being worked on')
                ->descriptionIcon('heroicon-m-arrow-path')
                ->color('warning'),
            
            Stat::make('Resolved', Ticket::where('status', 'resolved')->count())
                ->description('Successfully resolved')
                ->descriptionIcon('heroicon-m-check-circle')
                ->color('success'),
        ];
    }
}
