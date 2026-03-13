<?php $url = substr(CMS::$Router->Request->SubUrls[0], 1); ?>


<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Furniture in $catalog_name</li>

</ol>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-12">

            <div class="card">
                <div class="card-body">

                    <table id="table" class="table table-striped table-bordered" width="100%" cellspacing="0">
                        <thead>
                        <tr>
                            <th width="1px;">ID</th>
                            <th>Page ID</th>
                            <th>Catalog name</th>
                            <th>Item ids</th>
                            <th>Cost credits</th>
                            <th>Cost points</th>
                            <th>Points type</th>
                            <th>Amount</th>
                            <th>Options</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM catalog_items WHERE page_id = '$url'");
                        while ($SQL1R = $SQL1->fetch_object()) {
                            echo '
                             <tr>
                                <td>' . $SQL1R->id . '</td>
                                <td>' . $SQL1R->page_id . '</td>
                                <td>' . $SQL1R->catalog_name . '</td>
                                <td><a href="/ase/catalogue/furni/base/' . $SQL1R->item_ids . '" target="_blank">' . $SQL1R->item_ids . '</a></td>
                                <td>' . $SQL1R->cost_credits . '</td>
                                <td>' . $SQL1R->cost_points . '</td>
                                <td>' . $SQL1R->points_type . '</td>
                                <td>' . $SQL1R->amount . '</td>
                                <td width="20%">
                                    <form action="" method="post">
                                        <a href="/ase/catalogue/furni/edit/'.$SQL1R->id.'" class="btn btn-sm btn-primary">
                                            <i class="fa fa-pencil-alt"></i> Edit
                                        </a>
                                        <button type="submit" name="delete_furni" value="' . $SQL1R->id . '" class="btn btn-sm btn-danger">
                                            <i class="fa fa-trash"></i> Delete
                                        </button>
                                    </form>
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
    </div>
</section>
</div>