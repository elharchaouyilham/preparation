<?php
class Cercle extends Forme
{
    private $rayon;
    public function __construct($rayon)
    {
        $this->rayon = $rayon;
    }
    public function getRayon()
    {
        return $this->rayon;
    }
    public function calculerAire()
    {
        return pi() * pow($this->rayon, 2);
    }
}
