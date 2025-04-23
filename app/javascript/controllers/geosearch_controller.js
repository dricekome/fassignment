// Connects to data-controller="geosearch"


import { Controller } from "@hotwired/stimulus";
export default class extends Controller {
  static targets = ["latInput", "lngInput"];

  connect() {
    console.log("Stimulus 読み込み成功")
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          this.latInputTarget.value = position.coords.latitude;
          this.lngInputTarget.value = position.coords.longitude;
          this.drawMap(position.coords.latitude, position.coords.longitude);
        },
        (error) => {
          console.error("位置情報取得に失敗:", error);
        }
      );
    } else {
      alert("このブラウザは位置情報取得に対応していません");
    }
  }

  drawMap(lat, lng) {
    const map = new google.maps.Map(document.getElementById("map"), {
      center: { lat, lng },
      zoom: 15,
    });
    new google.maps.Marker({
      position: { lat, lng },
      map,
      title: "現在地",
    });

    const radiusMap = {
      1: 300,
      2: 500,
      3: 1000,
      4: 2000,
      5: 3000,
    };

    const selectedRange = document.getElementById("range")?.value || 3;
    const radius = radiusMap[selectedRange] || 1000;
    new google.maps.Circle({
      strokeColor: "#4285F4",
      strokeOpacity: 0.8,
      strokeWeight: 2,
      fillColor: "#4285F4",
      fillOpacity: 0.1,
      map,
      center: { lat, lng },
      radius: radius,
    });
  }
}
