Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628841;
	b=NoYt10o/5gm4H4+VdUAkOMhhZFwm80zEyqQ4XOu9Yodf6J/LSeln+VLbd06sogFb+3NO
	 s1d+70uYiw5huOV7S85gjQqFtXh8SZR7elJtQlbCEVfvkSrY56o8ktDnjxvVlFnPgWOPi
	 OsUzyEwJbk1K8uwqfFKDFvjFR1pmSspSIl5P/g8Jg+JTOAwaGLUo+VR++lGTZZJEa+6Hs
	 on3dIXN1Z7VXnz3/jWWv2O4ZdCarbPdYQeWKaLEjjPhKU4eFpmZbRFOKkX2m8UvUAWosM
	 eTX0Xv+1vlLUJMJDHhEEFlPNICzzMMXJCxoY/7ePoyJ6e+aYkk9SOrmeKfwKr8tPX1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628841;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=taOrhV2DTtw8CZGMnci4nrX9iAPRuoY/ds/SC4wFtVc=;
	b=BAeZ4Ohpjnml0bRLTab5bTzY9Npjm3vy3FkvW/g17F6zvebhXp6WrqKM1pSTi9bUVToz
	 YFF/ahgHTY8z9gFte8wZFMYu/l+Az7FL9HppRkPDZm20GUOsMtQp5aJvl3Hd0D7bNJTuT
	 oQIDLTr7PjW2teleCN/sp8wlyLfQN3pbm9ryIkY3gua4waIyl25tJSIKCn5mk74XZWjvO
	 SBqvr3HdjiiABO5bdnQRnStGLc3Y+vcu+9fXG/aySzcW0yEey5d6sAvKwEn+qP+fHOiNf
	 npmlmpqs0Lwzw8IYXZu1o/1P+2HFSYa0szJ7w7v50nX9h2tc3NemTCjTsDqePzUMuQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=agnWoNB2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.69
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012069.outbound.protection.outlook.com [52.103.14.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C93606A339;
	Mon,  7 Dec 2026 07:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C93606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=agnWoNB2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cg01GQioNfL6iHxvkgUsdIcaEUnvXPjNRXiJklW37YYiWKjhhlk7yRvjfK2DGLdKKtMNwSYLg+eVzhS9uSG7GQZXeoEG6ngsxym4rzD/PU6sEXtO3yKoSqIhOpTAuoDRR2wanqz1Qu9WkTbNfMwBp4U6JpI867UVWmp5uEANqOM/PIVXfTP5QV1H7HjBRRLzdEmJRoEMEfimHGn7fvGuwEBjcYV7hllTX8hJyHKvwhJs/fatxNgWhCcMylDrh1yeUhwJ/IrE+22T7ZPuvr4a6qhf3o+EgobC6WCd9Kc1ylZXcoff+mglbK2Db+6xlqFYylZS/0dXGXvAg4nuYslJPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=taOrhV2DTtw8CZGMnci4nrX9iAPRuoY/ds/SC4wFtVc=;
 b=M5/cjdAgpDrBzfV6NOWYvv/SsQPtIAqAgyB0K7Iso9b+7ztzDlHyrzOb502968Ip7SOTTGIkbnEIlYD9KNy/X5Qhh3kJA2WMg50N8PEwq9uUWKWsIrRH5iApUz/0z7eBEp8npWaq70+8JcAbENiiCkZOB/hplJf7ni3ONd2A4JksGAIQ7F0nclAu5C24UbYWlW2o47RI8KCuEKN/QhGDPCa3DhcBIccE/UyrQC8DNndgbz12NStPFrzJ5hJsHBnbyAEPjGxZy9XDJgPNvNmh8uM2PAT09fe4bOVU2vvjRJCLufWWhXDAHGb7+uh5c+GEBclghUT3WHY7bUGQY0Borg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=taOrhV2DTtw8CZGMnci4nrX9iAPRuoY/ds/SC4wFtVc=;
 b=agnWoNB2in8+4XqbIc74GhYBa22SpyUNpbqQBalSM43mDCthwhI11ugEXctaax8NTNLLPssiSic1TvlC1CX6z/ARmJgBDjJ1+TEcLdvS+j9qvaDdsAvy6UypspgQ2MFucSFgW02M2WcGxZL062k57HE5fT46c3utDq4VNlEmH15wGJ5ZwjhwZzviUw5WC+b7bD/xlAm00mMqvkdMtZD8R4QJ81iYRs1OfmVawPmEiZc2aePheQo6A1MN4uSIOh8RpFtk8yFdcPlFQPf7uJgHOG9Ugy0TnJBluBulK9+7FLYHw1IkRrYQfmG+2l4lkDkDIfAcH/NZIjsNcuaT050njQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DM4PR05MB10196.namprd05.prod.outlook.com (2603:10b6:8:180::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 07:33:59 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 07:33:59 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
CC: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, Mikulas
 Patocka <mpatocka@redhat.com>, "linux-raid@vger.kernel.org"
	<linux-raid@vger.kernel.org>, "dm-devel@lists.linux.dev"
	<dm-devel@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Yingjie Wang <x-professor@outlook.com>
Subject: [PATCH] md: check major_version before indexing super_types[] in
 analyze_sbs()
Thread-Topic: [PATCH] md: check major_version before indexing super_types[] in
 analyze_sbs()
Thread-Index: AQHdhh1S05z+8P+VtkGF7eZpGNaQJA==
Date: Mon, 7 Dec 2026 07:33:59 +0000
Message-ID: <20261207073357.3260613-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DM4PR05MB10196:EE_
x-ms-office365-filtering-correlation-id: 9147a3ff-2ec4-45ac-b1c0-08df54347543
x-ms-exchange-slblob-mailprops:
 feAVlmA1hHWA2BEffU3cZHEVyr7UW34wLL3asoFvZVS5r2kLZ37P1xhXg1x4F4qRRSsGsAqtC5x+WA6qpWONVw7KsVaYxuiLAFBPQv1q4L2BT4umAptzka5Eu8/npBm946HHn5T6gf27thzlrm5Y8w3l+ylO71AjJ2UdwhUDvjgQfxsN6eZ40ocuzc2CTS3wmR+hWYsQ+7py/8ALBlTyKHTtBEt0DvD6tCcaDf9QC9MkKwiyzZJNLAHy9hsoKoqOdSp6rcMeGyIX5kwdPPpFQInRVQ5HwmwY6si620Rh5aObVasC5cZLTJEJgrSNfCMHeJ+5sVgl3cNIzmVSEoNyHByQayiUUgyWw36gRqXzO7Rt6XnbTGEQZPhcv6T8EpWA5FO+yuX5zLhfWuBK+q/HuHW1J/41ipkClLSzCMoygMKvFIRnCwq18uDpEZYe0jt3DEdKQgIfIKHZHMy9PEPhiZjmt6oP9/D8rc7gADKC6ym9g3ImpKnnUUpnn3RmpbVZEI4mqgTMPglChH7dn8PLCQ1ScIF1qll3TJoswGGjsqFrVhHOTEOeFLP4C3g0ZeXoFJcoeMQHfC8x2lJuTCmvPSn1DYDmJaQYiZuyT8At8vB6V2kLjukDna3bpnxv3un2NveiTY5Bg34xvkIjOB2ewjRzn7EJCJvGSmDHfLUI0rPU8Qe6km5ww/c9wfXpsN3OV0F3H1wTr4dVM7fhGFCGNw==
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|31061999003|25010399006|51005399006|4140399003|24121999003|41001999006|22091999003|38102599003|8062599012|15080799012|8060799015|19110799012|40105399003|26121999007|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZE1OMjMwNHZ3dnBtQWhjTk9WanA2bW55MVZGbU9lN3lEMVgyZUsxRCtkb2NU?=
 =?utf-8?B?SkFoZ082RGFaUzRPRmFSbFZqWjg2c2V5WjFPODhaZmt6WHVJdWx0K3p1aURG?=
 =?utf-8?B?TExFRmgzeWhSbnJzeUZtVU9qRXlFRStYYk9yeWpMelhhamJ3bnFlLzA4ZS94?=
 =?utf-8?B?UStzeHVSdUdoSHI4MndnZHRRWHNIN1lBSmRuY1FaR2ZxK1FJTzJZNENCMU5o?=
 =?utf-8?B?ZkZ2MGV1WTFwZmVjUDRxbXg4RUVtTGtxcVVxSGg4bUNJZkdyaUxoQ1NETmhI?=
 =?utf-8?B?d2plc0xTK3l6bi9NZHRyYWFZSDhRRSs3NDdDYzNZUFRrZjNkZjdiQXVxNEFU?=
 =?utf-8?B?SjAwcm9Rak9kOEs0cHRRY1hGaVRSUHFZOEV5VUM4c3N0RlBEZXBUWHpuVWQ3?=
 =?utf-8?B?OUNveDRmVDJHZTBORnI5U2pLTURUMkVzRVY3Qy92Vmx4M2FSbFFSamRjUDlO?=
 =?utf-8?B?NGJWN0dteU5yZTEvRGZvY0FEVUh4UHZ1WUNlNlVkak4wUUZ1SVJhNE1Ib2Zi?=
 =?utf-8?B?bnJKUUtrS3Z3KzJjdTZtdFBSRjVvaStRNUFqNGF3dCtOMVdxVUZFZkpOTEkx?=
 =?utf-8?B?UXJlbmJxbjRtRjhSQk82bmlWREt2U3Z0L2VsVVc4LzZIN2pkRk1LQ3o5aDZl?=
 =?utf-8?B?SklOSHRLRm5Ja1pISkI0bUtFSFF6S1dvVmZ4ckFQc0ZZR1hEbVpzTVJtZ3FH?=
 =?utf-8?B?TUZMSlp2QnRWMXFxeFN5SGtReEp3cFNrYWtGQnp3cm0wd1VSVjVnWURMQzRs?=
 =?utf-8?B?RVhoK3NjaUxRWXRHRGtvd1VJekFzR2ZXeWVZOUxPNnpnQW1IM0NNWDhzWEY2?=
 =?utf-8?B?TTRoeFlUTUwwaWw5RkxsWWd4VE44Rzd5TzBOY3pocE16QXZNMHVXeFJ2VzVk?=
 =?utf-8?B?REFlOHo4WjFVM2FTaW13dDZhcTB3SGtpdXZsQXNSNmxYNzkxdUhBcURvdGh2?=
 =?utf-8?B?RUtoaGRjSUlqWXdMZ2hyTGNWOFFxcEhvZ3NXYlZjMlErWS9oUEdyekJtYitw?=
 =?utf-8?B?WE5pdU90NGFCUEkxQkcrTVJNN3lTclNlLzU0eEdKRWw4NGFzYnZGWmd6WkhN?=
 =?utf-8?B?L3JqUkFuNDZSL0U3MmttYVMrVXhOc1lzd0NoK1VaSmdLbVNqcGNON2N6Mytz?=
 =?utf-8?B?enMvMnJ0Mm41NXZnMDh6V25EOXJZTTZKQ2FsUnZHTGREb1pCS3h1OUF5RjRy?=
 =?utf-8?B?dzZLTFlWVkw4RnNEZk5DcmZGRlRHSnl2ejlhODNCVWNEaS9yMVFpMVh2ZUNs?=
 =?utf-8?B?NEV5L3JTbkRHOXM5MUpsLzhtL2duZW9zbVF0czRhc2NWbjNtaXRWZjFEQlc5?=
 =?utf-8?B?NW1BYS9wTjVWRTRhNUhRd3lldzNKK0l4WHJkdGJpOWpjMUtaZCtSRlNVUEZZ?=
 =?utf-8?B?cXF0bkJVcmUycVRHeW81eVVqV1R1a1gwbGhndjRCYTZzOXE4UGZrQ3RPd3l0?=
 =?utf-8?B?Rk90R29tVnJJS0JmTXBoOXkzc3VSK2FqN3pYNEpQcGcycjJQZlgvbzhxUXh4?=
 =?utf-8?Q?lHtV5MzcuGG/p11+LHNaRAdjRcv?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eFVqaWNqRnRIOVR0YXJGcmhzNzBpTXB0YnBhYXlQYmJCRUszWEhkYm1nM1Bn?=
 =?utf-8?B?SlVRaWhobm1kQ053MTF0SUhSRnorckRaQjFBdkxscG5OR20vNVFrakF4YXVv?=
 =?utf-8?B?OXJXMGhVd2tpSnNaS2xXbHhuSEhlbEkzNWJCNjZHa3I2MzlxdXlyVzJyb2Rj?=
 =?utf-8?B?TjVFNzk2ZjE5RURzVGwzQjZJOWQ3VXVuNTBjVnVmdHppVnE1N3NscmQwcFQw?=
 =?utf-8?B?K2EvcmRuZlkrSTl5RHhlRm9uWDY0dzJwbW5LTWpOZndKdUNSM0Vsb2toZlpP?=
 =?utf-8?B?aXZ4ekNEZkRNbGxpc3pyTXZVYUxVdU5uU3h6T00rTW93UlppeGErcGVJOWlr?=
 =?utf-8?B?Y1ZJUE8renlXdklNbGI2TjNJS0RJZU53YTBoRkFDM3A0aWZpK2h0NVYxelBH?=
 =?utf-8?B?dHJ4bkIyUzNUNUMxa1VTYTVzWVJnaWtrdWRHc0xGSHRjWFk3MHJCRmtXbHBN?=
 =?utf-8?B?ZDNiS1QrT3dCK0pJM3p6aHdJL1ZUNFJHbVVuK0dFdkdwVzR1QmhpVnNoWEx3?=
 =?utf-8?B?K0d2Y2JyeHU5SmVBSW9EMDZlTGV4U3VkdktkbmwrNXBuUVkzcFZlSVJoKzQ1?=
 =?utf-8?B?T2NhRU0vSE8rQ2NLTFo2dnpKQlVyclVzTWh2c1JBQWQyOTFhaUdTWkQ3UWts?=
 =?utf-8?B?QW5hS2VlOUFQd1MrTE1CVkQzcDA3aW1HdENpbUpVQkdxRzdVOHVyaDR0Z2tw?=
 =?utf-8?B?aHNPUHpLMThvbFBaVTdHTXJrTDFRSUlJM2VUdHcrT0ladURoaDNPYm1ZRXRq?=
 =?utf-8?B?RXlEMmpvUXMxZjRGN1hGNDRIWElTOWovWHlndmplNUZQbUw1SjFwUEpLTDJK?=
 =?utf-8?B?VzU2Y1ROa3VYam8zczUxbU1FVWNQVjMvbnBpeU9jemtNUEMyUHEzUU5pdkgx?=
 =?utf-8?B?czErK2E3ck5LRGRCRkNmajZ5eWQwMmxyTHpqd3dDcm5KWXhEelJQYVVzT3Fl?=
 =?utf-8?B?eXpNVUZHN0licW14OUJQdTRSRnU4cmxWMDczTlp5T2lVUXNZYlpzWXBXV1ND?=
 =?utf-8?B?WWVwVXNsbXJVbExwVVN3R1UrVTQ5OFhyWnJJd3hGaU03dEEwTHppTVBzSnNY?=
 =?utf-8?B?K1Joa1plY0RKZWVWQVZRZEQ0SVdWU2tvdTc0MlVHY3M5ZFdrYUQzOUg0NXJT?=
 =?utf-8?B?VGZlMHJFMzZGSDhuK0Vja1lzeCtJQ3NKMHJxc2JNSE9YN2FScE9tNWNSMndK?=
 =?utf-8?B?eS9TNHVMMk5YbHlPK2hUNEo1c2g4WU84WEd3SE1XMTBMWDQxR1FVS1NOUmY3?=
 =?utf-8?B?cm1DTVZ5M2tXUzNkNTdmREk1cW1Rem1aQVRJMTdNRytiV0RCclNWdDk4b2hI?=
 =?utf-8?B?OTQxZEhsZXdVdkQrbWNCMzFobm4yQjRBNGx3WHl1cmV5OW1oZXo5a0g5Qmw2?=
 =?utf-8?B?UFFjNEEyQTZaeUpaTlZlNFFnQUFFV0tqMzRBNDl6OVRLN2ZvQlRZMGw5Z1Fz?=
 =?utf-8?B?enY3c3BPMHEzVzBTRzZrbVNYZU4yN2NEUVlJamMxNVZOc2R4alYycnlwUlc5?=
 =?utf-8?B?WXJXWU1kSzl3eG9uckhXMWZFRHNFS09IekdTcktDQVBJRlhUODFDVG1ocEVo?=
 =?utf-8?B?WGpCQUdQZWp3QTlnMS9IcFo0Sis3eVNDVkozRkU4TlF3UlgveDBLNlg4dU1D?=
 =?utf-8?B?NndURVBBSkVtS1pZNXJCNHBBUVZMSXF5SDAzSE8rRXc1SWpSMTJ3Mnl1d203?=
 =?utf-8?B?SlN2YTduUEI4R3VDTy9YbWcyNno2RitrMFBwa3lXSnJzYjA0SER5Nisvc0d3?=
 =?utf-8?B?alpja3R5YnoyeXJuVE5BRUEvcGhPcE9tNFZMODJnQVZBSVIxcFBFQ04wcld4?=
 =?utf-8?B?RGY2MEJvdk0vOUtyTGZIalNaeklTVjJzYVhQVWQyalkzUzFtdklVN3NHS2o1?=
 =?utf-8?Q?q5u5J+BR/2Tfl?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9147a3ff-2ec4-45ac-b1c0-08df54347543
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:33:59.1857
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR05MB10196

YW5hbHl6ZV9zYnMoKSBpbmRleGVzIHN1cGVyX3R5cGVzW10gd2l0aCBtZGRldi0+bWFqb3JfdmVy
c2lvbiB3aXRob3V0CmNoZWNraW5nIGl0LiAgVGhlIG1ldGFkYXRhX3ZlcnNpb24gc3lzZnMgYXR0
cmlidXRlIGFuZCBTRVRfQVJSQVlfSU5GTwpvbmx5IGFjY2VwdCB2ZXJzaW9ucyB0aGF0IGhhdmUg
YW4gZW50cnksIGJ1dCBkbS1yYWlkIHNldHMgbWFqb3JfdmVyc2lvbgp0byAyIGZvciBpdHMgb3du
IG1ldGFkYXRhLiAgZG0tcmFpZCBub3JtYWxseSBuZXZlciBnZXRzIGhlcmUsIGJlY2F1c2UKbWRf
cnVuKCkgb25seSBjYWxscyBhbmFseXplX3NicygpIHdoZW4gbWRkZXYtPnJhaWRfZGlza3MgaXMg
MC4KCkEgY3JhZnRlZCBkbS1yYWlkIHN1cGVyYmxvY2sgd2l0aCBudW1fZGV2aWNlcyA9PSAwIGRv
ZXMgZ2V0IGhlcmUuCmFuYWx5emVfc2JzKCkgdGhlbiByZWFkcyBwYXN0IHRoZSBlbmQgb2YgdGhl
IHR3byBlbnRyaWVzIG9mCnN1cGVyX3R5cGVzW10gYW5kIGNhbGxzIHRocm91Z2ggd2hhdGV2ZXIg
Zm9sbG93cyB0aGVtLiAgV2l0aCBLQVNBTiBhbmQKVUJTQU4sIHRoaXMgc2hvd3MgdXAgYXMgYW4g
b3V0LW9mLWJvdW5kcyByZWFkIG9mIHN1cGVyX3R5cGVzWzJdLApmb2xsb3dlZCBieSBhIGNhbGwg
dG8gYWRkcmVzcyAwLgoKZG0tcmFpZCBpcyBmaXhlZCBzZXBhcmF0ZWx5IHRvIHJlamVjdCBzdWNo
IHN1cGVyYmxvY2tzICgiZG0gcmFpZDoKdmFsaWRhdGUgc3VwZXJibG9jayBudW1fZGV2aWNlcyBh
bmQgcmFpZDEwIGdyb3VwIHNpemUiKS4gIEFsc28gbWFrZQphbmFseXplX3NicygpIGZhaWwgZm9y
IGEgbWFqb3JfdmVyc2lvbiBpdCBkb2VzIG5vdCBrbm93LCBhcwpzeW5jX3N1cGVyKCkgYWxyZWFk
eSBkb2VzIHdpdGggYSBCVUdfT04oKS4KClNpZ25lZC1vZmYtYnk6IFlpbmdqaWUgV2FuZyA8eC1w
cm9mZXNzb3JAb3V0bG9vay5jb20+Ci0tLQogZHJpdmVycy9tZC9tZC5jIHwgNyArKysrKysrCiAx
IGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZC9t
ZC5jIGIvZHJpdmVycy9tZC9tZC5jCmluZGV4IDAzZTM1Mzg2YTgwMi4uNTZiYzJlMDgxYmM0IDEw
MDY0NAotLS0gYS9kcml2ZXJzL21kL21kLmMKKysrIGIvZHJpdmVycy9tZC9tZC5jCkBAIC0zOTE0
LDYgKzM5MTQsMTMgQEAgc3RhdGljIGludCBhbmFseXplX3NicyhzdHJ1Y3QgbWRkZXYgKm1kZGV2
KQogewogCXN0cnVjdCBtZF9yZGV2ICpyZGV2LCAqZnJlc2hlc3QsICp0bXA7CiAKKwlpZiAobWRk
ZXYtPm1ham9yX3ZlcnNpb24gPCAwIHx8CisJICAgIG1kZGV2LT5tYWpvcl92ZXJzaW9uID49IEFS
UkFZX1NJWkUoc3VwZXJfdHlwZXMpKSB7CisJCXByX3dhcm4oIm1kOiBpbnZhbGlkIHN1cGVyYmxv
Y2sgbWFqb3IgdmVyc2lvbiAlZFxuIiwKKwkJCW1kZGV2LT5tYWpvcl92ZXJzaW9uKTsKKwkJcmV0
dXJuIC1FSU5WQUw7CisJfQorCiAJZnJlc2hlc3QgPSBOVUxMOwogCXJkZXZfZm9yX2VhY2hfc2Fm
ZShyZGV2LCB0bXAsIG1kZGV2KQogCQlzd2l0Y2ggKHN1cGVyX3R5cGVzW21kZGV2LT5tYWpvcl92
ZXJzaW9uXS4KCmJhc2UtY29tbWl0OiA0ZGNlOTdjNmMyNjU1NDQzNDJlNzE2ZTYyZmQyNGJiYjIz
MjU5MGM1Ci0tIAoyLjQzLjAKCg==
