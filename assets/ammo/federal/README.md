https://www.federalpremium.com/ballistics-calculator

1. caliber from caliber.xml

```xml
<!-- EXAMPLE -->
<option id="17 Hornet" value="17 Hornet">17 Hornet</option>
```

2. post value to BulletStyles endpoint

```
POST https://www.federalpremium.com/on/demandware.store/Sites-VistaFederal-Site/default/BallisticCalculator-BulletStyles

FORM
caliber=17+Hornet

RES
{
  "action": "BallisticCalculator-BulletStyles",
  "queryString": "",
  "locale": "default",
  "bulletStyles": [
    "Tipped Varmint"
  ],
  "__gtmEvents": [
    null
  ]
}
```

3. post bullet styles to BulletWeights endpoint

```
POST https://www.federalpremium.com/on/demandware.store/Sites-VistaFederal-Site/default/BallisticCalculator-BulletWeights


FORM
caliber=17+Hornet&bulletStyle=Tipped+Varmint


RES
{
  "action": "BallisticCalculator-BulletWeights",
  "queryString": "",
  "locale": "default",
  "bulletWeights": [
    {
      "bulletWeight": "20",
      "productIds": [
        "11-AE17H20TVP"
      ],
      "ammoType": "1"
    }
  ],
  "__gtmEvents": [
    null
  ]
}
```

4. post caliber, bullet style, and bullet weight to LoadDetails

```
POST https://www.federalpremium.com/on/demandware.store/Sites-VistaFederal-Site/default/BallisticCalculator-LoadDetails

FORM
caliber=17+Hornet&bulletStyle=Tipped+Varmint&bulletWeight=20&muzzleVelocity=

RES

{
  "action": "BallisticCalculator-LoadDetails",
  "queryString": "",
  "locale": "default",
  "loadDetails": {
    "ammoType": "1",
    "mv": "3610",
    "bc": ".185",
    "muzzleVelocitys": [
      "3610"
    ],
    "loadNumber": [
      "11-AE17H20TVP"
    ],
    "loadProductNames": [
      "Varmint & Predator, 17 Hornet, 20 Grain, Tipped Varmint, 3610 fps 17 Hornet"
    ]
  },
  "__gtmEvents": [
    null
  ]
}
```
