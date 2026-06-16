import { Component,OnInit } from '@angular/core';
import { ProductService } from '../product.service';


@Component({
  selector: 'app-product-list',
  templateUrl: './product-list.component.html',
  styleUrls: ['./product-list.component.css']
})
export class ProductListComponent implements OnInit {
  productList: any;
  constructor(private ProductService: ProductService){

  }

  ngOnInit():void{
    this.ProductService.getAllProducts().subscribe(data=>this.productList =data);
    console.log(this.productList);
  }
  dleteProrduct(pid:number){
    this.ProductService.delteProduct(pid).subscribe(_datae=>console.log("Product delted"));
    this.ngOnInit();
  }
}
