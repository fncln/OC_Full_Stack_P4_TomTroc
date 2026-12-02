<?php
/**
 * Page d'un livre : image, titre, auteur et description.
 * Un livre sans photo affiche l'image par défaut (assets/img/book-placeholder.svg).
 * Le nom du propriétaire est un lien vers son profil public, avec un lien pour lui envoyer un message.
 *
 * @var App\Core\View $this
 * @var App\Entity\Book $book
 */
?>
<div class="breadcrumb-bar">
    <nav class="breadcrumb container" aria-label="Fil d'Ariane">
        <ol class="breadcrumb__list">
            <li><a class="breadcrumb__link" href="<?= $this->escape($this->url('/books')) ?>">Nos livres</a></li>
            <li aria-current="page"><?= $this->escape($book->getTitle()) ?></li>
        </ol>
    </nav>
</div>
<article class="book-detail">
    <div class="book-detail__media">
        <img class="book-detail__image"
             src="<?= $this->escape($this->bookImageUrl($book->getImage())) ?>"
             width="720" height="863" alt="<?= $book->hasImage() ? 'Couverture du livre ' . $this->escape($book->getTitle()) : '' ?>">
    </div>
    <div class="book-detail__content">
        <h1 class="book-detail__title"><?= $this->escape($book->getTitle()) ?></h1>
        <p class="book-detail__author">par <?= $this->escape($book->getAuthor()) ?></p>
        <hr class="book-detail__rule">
        <h2 class="label-title">Description</h2>
        <div class="book-detail__description">
<?php foreach ($book->getDescriptionParagraphs() as $paragraph) : ?>
            <p><?= nl2br($this->escape($paragraph)) ?></p>
<?php endforeach; ?>
        </div>
        <h2 class="label-title book-detail__owner-label">Propriétaire</h2>
        <p class="owner-chip">
            <a class="owner-chip__link" href="<?= $this->escape($this->url('/members/' . $book->getUserId())) ?>">
                <span class="owner-chip__photo">
                    <img class="owner-chip__avatar" src="<?= $this->escape($this->avatarUrl($book->getOwnerAvatar())) ?>"
                        width="48" height="48" alt="">
                </span>
                <span class="owner-chip__name"><?= $this->escape($book->getOwnerUsername()) ?></span>
                <span class="sr-only"> : voir son profil</span>
            </a>
        </p>
<?php $isOwner = $currentUser?->getId() === $book->getUserId(); ?>
<?php if ($isOwner === false) : ?>
        <a class="btn btn--primary" href="<?= $this->escape($this->url('/messages/' . $book->getUserId())) ?>">Envoyer un message</a>
<?php endif; ?>
    </div>
</article>
