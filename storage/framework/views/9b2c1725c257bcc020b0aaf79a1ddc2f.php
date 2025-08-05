<div class="space-y-6">
    <!-- En-tête de la page -->
    <div class="bg-white rounded-lg shadow-md p-6">
        <h2 class="text-2xl font-bold text-gray-900 mb-4">Réservation de Propriétés</h2>
        <p class="text-gray-600">
            <!--[if BLOCK]><![endif]--><?php if(!$showBookingForm): ?>
                <span class="text-blue-600 font-medium">Étape 1 :</span> Sélectionnez une propriété ci-dessous pour commencer votre réservation.
            <?php else: ?>
                <span class="text-green-600 font-medium">Étape 2 :</span> Choisissez vos dates et confirmez votre réservation.
            <?php endif; ?><!--[if ENDBLOCK]><![endif]-->
        </p>
    </div>

    <!-- Messages d'info/erreur avec animation -->
    <!--[if BLOCK]><![endif]--><?php if($message): ?>
        <div class="p-4 rounded-lg transition-all duration-500 <?php echo e($messageType === 'success' ? 'bg-green-100 text-green-700 border border-green-300' : 'bg-red-100 text-red-700 border border-red-300'); ?>">
            <div class="flex items-center">
                <!--[if BLOCK]><![endif]--><?php if($messageType === 'success'): ?>
                    <svg class="w-5 h-5 mr-2" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
                    </svg>
                <?php else: ?>
                    <svg class="w-5 h-5 mr-2" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clip-rule="evenodd"></path>
                    </svg>
                <?php endif; ?><!--[if ENDBLOCK]><![endif]-->
                <?php echo e($message); ?>

            </div>
        </div>
    <?php endif; ?><!--[if ENDBLOCK]><![endif]-->

    <!-- Grille des propriétés disponibles -->
    <!--[if BLOCK]><![endif]--><?php if(!$showBookingForm): ?>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <!--[if BLOCK]><![endif]--><?php $__currentLoopData = $properties; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $property): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                <div class="card hover:shadow-lg transition-all duration-300 cursor-pointer border-2 hover:border-blue-300" 
                     wire:click="selectProperty(<?php echo e($property->id); ?>)">
                    <div class="relative">
                        <div class="absolute top-2 right-2 bg-blue-100 text-blue-800 px-2 py-1 rounded-full text-xs font-medium">
                            Disponible
                        </div>
                        <h3 class="text-lg font-semibold text-gray-900 mb-2"><?php echo e($property->name); ?></h3>
                        <p class="text-gray-600 mb-3"><?php echo e(Str::limit($property->description, 100)); ?></p>
                        <div class="flex justify-between items-center mb-4">
                            <span class="text-2xl font-bold text-primary"><?php echo e(number_format($property->price_per_night, 2)); ?>€</span>
                            <span class="text-sm text-gray-500">par nuit</span>
                        </div>
                        <div class="bg-blue-50 p-3 rounded-lg mb-4">
                            <p class="text-sm text-blue-700 text-center">
                                <svg class="w-4 h-4 inline mr-1" fill="currentColor" viewBox="0 0 20 20">
                                    <path d="M3 4a1 1 0 011-1h12a1 1 0 011 1v2a1 1 0 01-1 1H4a1 1 0 01-1-1V4zM3 10a1 1 0 011-1h6a1 1 0 011 1v6a1 1 0 01-1 1H4a1 1 0 01-1-1v-6zM14 9a1 1 0 00-1 1v6a1 1 0 001 1h2a1 1 0 001-1v-6a1 1 0 00-1-1h-2z"></path>
                                </svg>
                                Cliquez pour réserver cette propriété
                            </p>
                        </div>
                        <button class="btn-primary w-full">
                            Réserver maintenant
                        </button>
                    </div>
                </div>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?><!--[if ENDBLOCK]><![endif]-->
        </div>
    <?php endif; ?><!--[if ENDBLOCK]><![endif]-->

    <!-- Formulaire de réservation -->
    <!--[if BLOCK]><![endif]--><?php if($showBookingForm && $selectedProperty): ?>
        <div class="bg-white rounded-lg shadow-lg p-6 border-2 border-blue-200" id="booking-form">
            <div class="flex justify-between items-center mb-6">
                <div>
                    <h3 class="text-2xl font-semibold text-gray-900">
                        🏠 Réservation : <?php echo e($selectedProperty->name); ?>

                    </h3>
                    <p class="text-sm text-gray-600 mt-1">Complétez les informations ci-dessous pour finaliser votre réservation</p>
                </div>
                <button wire:click="resetForm" class="text-gray-500 hover:text-gray-700 p-2 rounded-full hover:bg-gray-100">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>

            <!-- Informations de la propriété sélectionnée -->
            <div class="bg-blue-50 rounded-lg p-4 mb-6">
                <h4 class="font-medium text-blue-900 mb-2">Propriété sélectionnée</h4>
                <p class="text-blue-800 text-sm mb-2"><?php echo e($selectedProperty->description); ?></p>
                <p class="text-blue-900 font-bold"><?php echo e(number_format($selectedProperty->price_per_night, 2)); ?>€ par nuit</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <label for="startDate" class="block text-sm font-medium text-gray-700 mb-2">
                        Date d'arrivée
                    </label>
                    <input type="date" 
                           id="startDate"
                           wire:model.live="startDate" 
                           wire:change="checkAvailability"
                           class="form-input w-full"
                           min="<?php echo e(date('Y-m-d', strtotime('+1 day'))); ?>">
                    <!--[if BLOCK]><![endif]--><?php $__errorArgs = ['startDate'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?> 
                        <span class="text-red-500 text-sm"><?php echo e($message); ?></span> 
                    <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?><!--[if ENDBLOCK]><![endif]-->
                </div>

                <div>
                    <label for="endDate" class="block text-sm font-medium text-gray-700 mb-2">
                        Date de départ
                    </label>
                    <input type="date" 
                           id="endDate"
                           wire:model.live="endDate" 
                           wire:change="checkAvailability"
                           class="form-input w-full"
                           min="<?php echo e($startDate ?: date('Y-m-d', strtotime('+2 days'))); ?>">
                    <!--[if BLOCK]><![endif]--><?php $__errorArgs = ['endDate'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?> 
                        <span class="text-red-500 text-sm"><?php echo e($message); ?></span> 
                    <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?><!--[if ENDBLOCK]><![endif]-->
                </div>
            </div>

            <!--[if BLOCK]><![endif]--><?php if($startDate && $endDate): ?>
                <div class="mt-6 p-6 bg-gradient-to-r from-green-50 to-blue-50 rounded-lg border border-green-200">
                    <div class="flex items-center mb-4">
                        <svg class="w-6 h-6 text-green-600 mr-2" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
                        </svg>
                        <h4 class="text-lg font-semibold text-gray-900">Résumé de votre réservation</h4>
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">
                        <div class="space-y-2">
                            <div class="flex justify-between">
                                <span class="font-medium text-gray-700">Propriété:</span>
                                <span class="text-gray-900"><?php echo e($selectedProperty->name); ?></span>
                            </div>
                            <div class="flex justify-between">
                                <span class="font-medium text-gray-700">Arrivée:</span>
                                <span class="text-gray-900"><?php echo e(date('d/m/Y', strtotime($startDate))); ?></span>
                            </div>
                            <div class="flex justify-between">
                                <span class="font-medium text-gray-700">Départ:</span>
                                <span class="text-gray-900"><?php echo e(date('d/m/Y', strtotime($endDate))); ?></span>
                            </div>
                        </div>
                        <div class="space-y-2">
                            <?php
                                $nights = \Carbon\Carbon::parse($startDate)->diffInDays(\Carbon\Carbon::parse($endDate));
                                $total = $nights * $selectedProperty->price_per_night;
                            ?>
                            <div class="flex justify-between">
                                <span class="font-medium text-gray-700">Nombre de nuits:</span>
                                <span class="text-gray-900"><?php echo e($nights); ?></span>
                            </div>
                            <div class="flex justify-between">
                                <span class="font-medium text-gray-700">Prix par nuit:</span>
                                <span class="text-gray-900"><?php echo e(number_format($selectedProperty->price_per_night, 2)); ?>€</span>
                            </div>
                            <div class="flex justify-between text-lg font-bold text-green-700 pt-2 border-t border-green-200">
                                <span>Total:</span>
                                <span><?php echo e(number_format($total, 2)); ?>€</span>
                            </div>
                        </div>
                    </div>
                </div>
            <?php endif; ?><!--[if ENDBLOCK]><![endif]-->

            <div class="mt-6 flex flex-col sm:flex-row gap-4">
                <button wire:click="checkAvailability" 
                        class="btn-secondary flex-1 flex items-center justify-center"
                        <?php if(!$startDate || !$endDate): ?> disabled <?php endif; ?>>
                    <svg class="w-5 h-5 mr-2" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"></path>
                    </svg>
                    Vérifier la disponibilité
                </button>
                <button wire:click="createBooking" 
                        class="btn-primary flex-1 flex items-center justify-center text-lg font-semibold py-3"
                        <?php if(!$startDate || !$endDate): ?> disabled <?php endif; ?>>
                    <svg class="w-5 h-5 mr-2" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"></path>
                    </svg>
                    Confirmer ma réservation
                </button>
            </div>
        </div>
    <?php endif; ?><!--[if ENDBLOCK]><![endif]-->
</div>

<script>
document.addEventListener('livewire:init', () => {
    Livewire.on('property-selected', (event) => {
        // Scroll vers le formulaire de réservation
        setTimeout(() => {
            const bookingForm = document.getElementById('booking-form');
            if (bookingForm) {
                bookingForm.scrollIntoView({ 
                    behavior: 'smooth', 
                    block: 'start' 
                });
            }
        }, 100);
    });
});
</script>
<?php /**PATH D:\Test\resources\views/livewire/booking-manager.blade.php ENDPATH**/ ?>