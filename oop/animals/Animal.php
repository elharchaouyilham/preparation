<?php
abstract class Animal
{
    protected $nom;
    public function __construct($nom)
    {
        $this->nom = $nom;
    }
    public function getNom($nom)
    {
        $this->nom = $nom;
    }
    public function faireBruit() {}

    public function sePresenter() {

    }
}
