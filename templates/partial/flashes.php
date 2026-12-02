<?php
/**
 * Messages affichés une seule fois (ex. "Vos informations ont bien été enregistrées.").
 * Ils s'affichent en pop-up sous le header. Un message de confirmation disparaît tout seul
 * après quelques secondes (animation CSS dans forms.css, sans JavaScript).
 *
 * @var App\Core\View $this
 * @var array<int, array{type: string, message: string}> $flashes
 */
?>
<?php if (count($flashes) > 0) : ?>
<div class="flashes">
<?php foreach ($flashes as $flash) : ?>
    <p class="alert alert--<?= $this->escape($flash['type']) ?>" role="<?= $flash['type'] === 'error' ? 'alert' : 'status' ?>"><?= $this->escape($flash['message']) ?></p>
<?php endforeach; ?>
</div>
<?php endif; ?>
