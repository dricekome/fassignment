// Connects to data-controller="geosearch"


import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["latInput", "lngInput"];

  connect() {
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          this.latInputTarget.value = position.coords.latitude;
          this.lngInputTarget.value = position.coords.longitude;
        },
        (error) => {
          console.error("位置情報取得に失敗:", error);
        }
      );
    } else {
      alert("このブラウザは位置情報取得に対応していません");
    }
  }
}
