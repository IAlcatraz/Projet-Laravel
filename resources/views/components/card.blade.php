@props(['class' => ''])

@php
$classes = 'bg-white rounded-lg shadow-md p-6 border border-gray-200 ' . $class;
@endphp

<div {{ $attributes->merge(['class' => $classes]) }}>
    {{ $slot }}
</div>
