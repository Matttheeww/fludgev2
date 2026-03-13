<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Catalogue pages</li>

</ol>

<div class="container-fluid">

    <div class="card">
        <div class="card-body">
            <form action="" method="post">
                <div class="row">
                    <div class="col-md-3">
                        <input name="item_id" class="form-control" />
                        <br />
                    </div>
                </div>
                <button type="submit" name="find" class="btn btn-sm btn-danger">
                    <i class="fa fa-search"></i> Quick Fix
                </button>
                <button type="submit" name="add" value="set" class="btn btn-sm btn-success">
                    <i class="fa fa-plus"></i> Add Page
                </button>
                <a href="/ase/catalogue/furni/add" class="btn btn-sm btn-primary">Add Furni</a>
            </form>
            <hr />
            <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll;" cellspacing="0">
                <thead>
                <tr>
                    <th width="1px;"></th>
                    <th width="1px;">ID</th>
                    <th>Parent ID</th>
                    <th>Caption</th>
                    <th>Min. Rank</th>
                    <th>Order Num.</th>
                    <th>Furni</th>
                    <th>Enabled</th>
                    <th>Visible</th>
                    <th>Options</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM catalog_pages");
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                     <tr>
                        <td><center><img src="'.Config::R('website_url').'/swf/c_images/catalogue/icon_'.$SQL1R->icon_image.'.png" /></center></td>
                        <td>'.$SQL1R->id.'</td>
                        <td>'.$SQL1R->parent_id.'</td>
                        <td>'.$SQL1R->caption.'</td>
                        <td>'.$SQL1R->min_rank.'</td>
                        <td>'.$SQL1R->order_num.'</td>
                        <td><a href="/ase/catalogue/furni/'.$SQL1R->id.'">( '.CMS::$SQL->query("SELECT id FROM catalog_items WHERE page_id = '$SQL1R->id'")->num_rows.' )</a></td>
                        <td>'.$SQL1R->enabled.'</td>
                        <td>'.$SQL1R->visible.'</td>
                        <td>
                            <a href="/ase/catalogue/edit/'.$SQL1R->id.'" class="btn btn-sm btn-primary">
                                <i class="fa fa-pencil-alt"></i> Edit
                            </a>
                        </td>
                    </tr>
                    ';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>
</div>