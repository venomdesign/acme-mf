import { Routes } from "@angular/router";
import { ProfileHomeComponent } from "./profile-home/profile-home.component";
import { ProfileDemoComponent } from "./profile-demo/profile-demo.component";

export const routes: Routes = [
  {
    path: "",
    component: ProfileHomeComponent,
  },
  {
    path: "demo",
    component: ProfileDemoComponent,
  },
];
