import { Routes } from "@angular/router";
import { OrdersHomeComponent } from "./orders-home/orders-home.component";
import { OrdersDemoComponent } from "./orders-demo/orders-demo.component";

export const routes: Routes = [
  {
    path: "",
    component: OrdersHomeComponent,
  },
  {
    path: "demo",
    component: OrdersDemoComponent,
  },
];
