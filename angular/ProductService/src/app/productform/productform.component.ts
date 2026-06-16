import { Component,OnInit } from '@angular/core';
import { ProductService } from '../product.service';
import { Product } from '../product';

@Component({
  selector: 'app-productform',
  templateUrl: './productform.component.html',
  styleUrls: ['./productform.component.css']
})
export class ProductformComponent implements OnInit {
  constructor(private productservice:ProductService){}

  ngOnInit(): void {
      
  }
  saveProduct(data:Product){
    this.productservice.saveProduct(data).subscribe(_data=>console.log("Product saved"));
   
  }

}
