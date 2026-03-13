<?php
if(Users::SessionHasRank(10)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase/catalogue', 'catalog_pages.php');
        $this->Map('/ase/catalogue/edit', 'edit_catalog_page.php');
        $this->Map('/ase/catalogue/furni', 'furniture.php');
        $this->Map('/ase/catalogue/furni/edit', 'edit_furni.php');
        $this->Map('/ase/catalogue/furni/base', 'edit_furnibase.php');
        $this->Map('/ase/catalogue/furni/add', 'add_furni.php');
    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>