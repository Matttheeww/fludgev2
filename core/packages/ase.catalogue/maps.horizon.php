<?php
if(Users::SessionHasRank(10)) {
    if(isset($_SESSION['ase'])) {
        $this->Map('/ase/catalogue', 'catalog_pages.horizon.php');
        $this->Map('/ase/catalogue/edit', 'edit_catalog_page.horizon.php');
        $this->Map('/ase/catalogue/furni', 'furniture.horizon.php');
        $this->Map('/ase/catalogue/furni/edit', 'edit_furni.horizon.php');
        $this->Map('/ase/catalogue/furni/base', 'edit_furnibase.horizon.php');
        $this->Map('/ase/catalogue/furni/add', 'add_furni.horizon.php');
    } else {
//        Site::Redirect('/ase/auth');
    }
}
?>