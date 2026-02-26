<?php
class Rectangle extends Forme
{
    private $largeur;
    private  $hauteur;
    public function __construct($largeur, $hauteur)
    {
        $this->hauteur = $hauteur;
        $this->largeur = $largeur;
    }
    public function getHauteur()
    {
        $this->hauteur;
    }
    public function getLargeur()
    {
        $this->largeur;
    }


    public function calculerAire()
    {
        return $this->largeur * $this->hauteur;
    }
}
