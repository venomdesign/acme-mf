import { Component } from "@angular/core";
import { RouterOutlet, RouterLink } from "@angular/router";
import { ButtonComponent } from "shared-ui";

@Component({
  selector: "app-root",
  imports: [RouterOutlet, RouterLink, ButtonComponent],
  templateUrl: "./app.component.html",
  styleUrl: "./app.component.scss",
})
export class AppComponent {
  title = "hub-shell";
}
