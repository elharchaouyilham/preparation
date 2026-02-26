<?php
class Chien extends Animal
{
    public function faireBruit() {
        echo "j'aboie";
    }

    public function sePresenter() {
         echo "je m'appele.{$this->nom}";
    }
}
