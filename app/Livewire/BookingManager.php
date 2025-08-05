<?php

namespace App\Livewire;

use App\Models\Property;
use App\Models\Booking;
use Livewire\Component;
use Illuminate\Support\Facades\Auth;

class BookingManager extends Component
{
    // Variables publiques pour le formulaire
    public $properties;
    public $selectedProperty = null;
    public $startDate = '';
    public $endDate = '';
    public $showBookingForm = false;
    public $message = '';
    public $messageType = '';

    // Initialisation du composant
    public function mount()
    {
        $this->properties = Property::all();
    }

    // Sélection d'une propriété
    public function selectProperty($propertyId)
    {
        $this->selectedProperty = Property::find($propertyId);
        $this->showBookingForm = true;
        $this->clearMessage();
        
        // Déclencher l'événement pour le scroll
        $this->dispatch('property-selected');
    }

    // Reset du formulaire
    public function resetForm()
    {
        $this->selectedProperty = null;
        $this->startDate = '';
        $this->endDate = '';
        $this->showBookingForm = false;
        $this->clearMessage();
    }

    // Création d'une nouvelle réservation
    public function createBooking()
    {
        \Log::info('CreateBooking appelée', [
            'user_id' => Auth::id(),
            'selectedProperty' => $this->selectedProperty ? $this->selectedProperty->id : null,
            'startDate' => $this->startDate,
            'endDate' => $this->endDate
        ]);

        // Validation des données
        $this->validate([
            'startDate' => 'required|date|after:today',
            'endDate' => 'required|date|after:startDate',
        ]);

        \Log::info('Validation passée');

        if (!$this->selectedProperty) {
            $this->setMessage('Veuillez sélectionner une propriété.', 'error');
            \Log::error('Aucune propriété sélectionnée');
            return;
        }

        // Vérification de la disponibilité
        if (!$this->selectedProperty->isAvailable($this->startDate, $this->endDate)) {
            $this->setMessage('Cette propriété n\'est pas disponible pour ces dates.', 'error');
            \Log::error('Propriété non disponible');
            return;
        }

        \Log::info('Propriété disponible, création de la réservation');

        // Création de la réservation
        $booking = Booking::create([
            'user_id' => 1, // Utilisateur fixe pour test
            'property_id' => $this->selectedProperty->id,
            'start_date' => $this->startDate,
            'end_date' => $this->endDate,
        ]);

        \Log::info('Réservation créée avec succès', ['booking_id' => $booking->id]);

        $this->setMessage('🎉 Réservation créée avec succès ! Votre réservation a été confirmée.', 'success');
        $this->resetForm();
        
        // Rafraîchir la page parent pour mettre à jour les statistiques
        $this->dispatch('booking-created');
        $this->dispatch('refresh-stats');
    }

    // Vérification de disponibilité en temps réel
    public function checkAvailability()
    {
        if ($this->selectedProperty && $this->startDate && $this->endDate) {
            if ($this->selectedProperty->isAvailable($this->startDate, $this->endDate)) {
                $this->setMessage('Propriété disponible pour ces dates.', 'success');
            } else {
                $this->setMessage('Propriété non disponible pour ces dates.', 'error');
            }
        }
    }

    // Helpers pour les messages
    private function setMessage($message, $type)
    {
        $this->message = $message;
        $this->messageType = $type;
    }

    private function clearMessage()
    {
        $this->message = '';
        $this->messageType = '';
    }

    public function render()
    {
        return view('livewire.booking-manager');
    }
}
