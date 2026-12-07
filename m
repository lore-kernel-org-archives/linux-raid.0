Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628839;
	b=4t8hS5BRpK7Ras/Pg1oRFGE7aYKuNK5ysyELKLtyEWzNJ0H0Ciqf4YZKd5d6WpzcP1zn
	 zBcRa/3sO8ODvjgvtSdgWgyu4e43uvZvc4lJ1X6XOZo81XzznrtcxKBKGbB+hGwMJwvY3
	 8DNXFsBQMuE5Pnjoh6fjK3MFnRJgLqfhGiOL5H6wBdKRwX1cP+bsmpcusYve+gtUdCcVo
	 ESAVX3pZNcRFVfBdhpbhg3yB+qpya2DuqLSGcj4V834lcVKLK0J/pcsz8M5HBdh2N20ID
	 OXo9rBrTDqxg3nzGIfdvyCDqi73mcOTwyRX8sLC7l9N3U9wQ9mykzWJh+PeA1mMN6yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628839;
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
	bh=o2IKZNbG7y8rCPkrYpFVUswp8R8iwiwIZ89d4LaxeGQ=;
	b=MdOD/kQcimUxHlKGHyyEW6g/1H8ymPjaExhLW4U/FV7JAkgcToh+7dh2JGj6+NY0MfbX
	 72lHxVdL+ymT0Qc74Q3ReLTopMon8Csd7t6VRoWbyQNZGp0hE1S890X8zn0hXAI/335KB
	 6RChqccIP9J+MJcHQ5cMAufNQ5/+c0TOJI+0MZ4O0iiqzqnCsm5Trl7MyqbIdqMT7l7rd
	 gIRmH1GhqUOBhfjCn9cGBZBGfZ87XN1Ql+4Mdiovf4KVP4D7qX7EGf+cOkeZh9A98Mrsn
	 Dpb60yWr46WC9jPh06ReawqJ83PpG0MRQpCymnAzNaCZAwQpQWUpWbZzCm+NIgz3zMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MZNQ7rpJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.51
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012051.outbound.protection.outlook.com [52.103.2.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32216606A337;
	Mon,  7 Dec 2026 07:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32216606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MZNQ7rpJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IFwInUBR6/Wxi2pFWMpEXEhbjbZN5xN5h5PBQ1WvYR3pS46lLm2jdtMM/xK5DrRLBBYh/F4SJgFYRIkMVuQs8X9Upt7CNjGo75ocDvIdl6A7qBP3jk7OR9hzdUjGQk2dGPyH1YHmohkM1BS4UMvuYPM5yyFqEjz/d1ySFBVz8SwDlBa7U4UqscNM7zppU163uCPUCHz/SIkOEVsyatftRT0lZuGAMt3/YA3NbC0dzp1kNCWh9j36Oyy619d4t05OwGZth/sxflLwX7pQIUHANMWOi9eqUfnK/rlXE68YSVgangGNYW/vCcS8ftzqOL68P9KSfRhnXLqSjf231nfmcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=o2IKZNbG7y8rCPkrYpFVUswp8R8iwiwIZ89d4LaxeGQ=;
 b=AaikYyQFyqErI7aaBE6LGykrFeOgbV3S100qmgJrZG3kJFEQsv5sdfhXZHv0E7+cVqOWp7o+U09iihCRhVO93luIGBoQx1378F1rt8A1KVgVzrHhdTawmdsUpzJIRtg3M3yOaV6tJYYpj3QjPIqZlYvncFcnoQkVmmXNeQF94F7wAy16OTqk6ee2oOieAxzFO5pa+024u3BaZuWHfbk+bx4PV7P/oXa+vPdONRXaCgsHf4NhW2FidxCSRAta1IvsWzrFBfz6wXI716AKDhINd3/ObvEeRFH22Vvr/DqIUq2OpcHWTNWFD6LSFWa4tH/EWey1EsfqA/rj3uE9xP3IPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o2IKZNbG7y8rCPkrYpFVUswp8R8iwiwIZ89d4LaxeGQ=;
 b=MZNQ7rpJJ9A5CJCH6mlG3MhWTtzQboRl33HjZ0fSVRwTH7H9ShvFpOOHWk6SUQwzs1t5j1P8zHOg7vfbfeqXf5pCFZd6abUFIb/lYOKyRTfqaLH38LpQwNfixE3ZD/cDRcVMkGoaVCLAQfMZcm6oHgRQlBgjcxIfzKj+OwY7Qcrqak9uusnJNjNtIIYJ+urxC/+8EOLRc/HmdFCrn446HVXeQUea8p5DPe6eQTu5Z0m8HfKQ99l34jrAlk1YzCZ7bQIUpLFuMEjsK85MJIgSuHj6d+Kt5236fjLDitg34WftfPX5sorDogZ2PrsHzUa9XAX2jDZWWwWxvyfs8ec12w==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DM4PR05MB10196.namprd05.prod.outlook.com (2603:10b6:8:180::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 07:33:57 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 07:33:57 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: Heinz Mauelshagen <heinzm@redhat.com>, "dm-devel@lists.linux.dev"
	<dm-devel@lists.linux.dev>, "linux-raid@vger.kernel.org"
	<linux-raid@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Yingjie Wang <x-professor@outlook.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH] dm raid: validate superblock num_devices and raid10 group
 size
Thread-Topic: [PATCH] dm raid: validate superblock num_devices and raid10
 group size
Thread-Index: AQHdhh1RKYc8oyRIHEOuhb+FYHes9g==
Date: Mon, 7 Dec 2026 07:33:57 +0000
Message-ID: <20261207073355.3260567-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DM4PR05MB10196:EE_
x-ms-office365-filtering-correlation-id: 198fc16c-a26e-48d8-6eea-08df5434742f
x-ms-exchange-slblob-mailprops:
 Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIrNC4E5IOlksK5HVWzGWd8v3umoJ0Og5O7iTm2IvKt2ryyZBRIeghIdPTcHhNVuW7fjds69sZsqlJ1ujebErYrRLVTd41XgYfzuT/FZ4fI/xl886HZrth3mvbsBPfB4oJ1zTnpPepuWGdw5svh4oY4a4nWmkw99sG5RyoXsrJXPpWF/3/wNrjjdecG9XdF9v4SXvMALCq6WxLtDo/Qc1jUiKh2Q/C4orw7gEqi/I54+WfKtnkRfZQt3vYPiNrX+e0/3/+VjcFW1ct/ReSdv5Crnw5MEW6bfSdGL3nMP/kjdA14KNVEuQdi5PEEy4kFWLBzEAsE05ZBr/WRUcMR2G3KZ6iUjrA2dvpqJWg0BZ/LO0BGZXjhcRCQFVSGgCSexyV0RzseGXT8yw1x9Vdtb7HdZ7xxqXCe1lj2N8+RnG2CGVr9Ej/Ulo7ew8/aePhWa+TVzssmWxj7oBNjoPF+chLqGk0tb4jXLZS67qQWp0D5S+AiqxWfHgxFfOp6DRBKNG8IrtEUl1meCk39kHUXf0ixYckqaOCVlJmD3eiTL40HFuN3VA/zBDO0T5VVUh8J1khQqTSjvf2xECqN+nCG9qwbMMWZ9EbMURKJqflOcyOLvepZeqX+bi1iNFwk69I9gh5UuSsrjZyBIkdIlHwfEEOHppC4PRfQ0Qvo6jfemWYuNQ4LmC/48L8lCu4tZgHa9HbwPc/jY9yNEpCyiy+jTfgmZapsdbUL70uXLoaIBtQJII=
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|31061999003|25010399006|51005399006|4140399003|24121999003|5062599005|41001999006|22091999003|38102599003|8062599012|15080799012|8060799015|19110799012|40105399003|26121999007|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?RDMzSmZ1dEJsRGowNzVFWjVtWGdWbTZKMklybWJldEhUdE9PNHlvUno5Z01u?=
 =?utf-8?B?NllnVjZ0aUxjZWdiYW1MSXo5Mko1aUJDeVUwMmJXVk9WRVdKUTYvT2xVTzZW?=
 =?utf-8?B?Rzd4UkVhYXhieEg0d3pHbThFdjVVeU1YTGNER0h4WGgvT0RYS2tRQWI4Uyt1?=
 =?utf-8?B?QmNaWTBWVnBzVjhLMDh3Vlg0WlJZR2x0cEZSSEVWN0R2VWt4UkRSa0VJaHU3?=
 =?utf-8?B?WWpBYnRhdVJ1T21YMHl5OFFPNUg5RTNOOGdGNzNXbmRDTFluaVZ2U1pJUzgr?=
 =?utf-8?B?VjV6SU85U01FRmhmODJIVHBkMEtmN3daZ2tzU25qTkJZcEdyY3ZWSVlnN2V6?=
 =?utf-8?B?aE9NMCtLYW0rQ0RUN0V2UVl0QXd1L2pvcXNMN2NKTTNDQjRXT09XOFNZOHZ4?=
 =?utf-8?B?aHpmMytMNS81WUxlQm5rWFZTdlRNclkzMkVFLzk2YTI5dW81RWl2OXBQd3dt?=
 =?utf-8?B?bXR3WlVpR1YzWXU1S000dmZCM0R1WFVleVJhZ1pXVStMTGFkMjg2aEg4UnI1?=
 =?utf-8?B?N2F5QUhOK1dUazJJTHlSM2pOUDlmYUtkT2paeHVvcDREemNwVjB6N2Zvb0dy?=
 =?utf-8?B?bHE3UFlLZnU1L0swVkJQSFUzdDgzU01sNjMxQzliaVN5YmhHM3BEUGk4V3JV?=
 =?utf-8?B?TERidXM3SGExa01JVWdQd20xaFMzYnhXdHhpWnYvQ3ZCcHcwRGlYL3Y4cGNy?=
 =?utf-8?B?VVZ2SDJIdW4vM2J2b1NCZ29IUm4xNjBXekZlRitZNDIzODhLbStoMFkxbS85?=
 =?utf-8?B?R3ZmR1BUVWwzU1pvK0s1ZlY3Zk9LSlJyaGVNeFNtYkU3bE4zc1A1WnlmNDRF?=
 =?utf-8?B?TGFFczJxd3JTODRmK1RValNKKzNad25tRjlRSmVmaXdMdVo1Y2NBRlNtSHNq?=
 =?utf-8?B?T0NVb0JLVDNUMjFObEtzWXFWL2xGQTNmZnZnc05HdnVZYmJzZjBob0RuYmVl?=
 =?utf-8?B?VVB2Rm5KOC9JRFR5ZmJRaTZHVFVyL0xWTStDTDRxMHVGNll0Tzh0WHgzMVBo?=
 =?utf-8?B?T3NYY1ZIZjNGQTN5QWdnVDh0eUVVMjNvaVM4NGRKOUVCWDFJNmhaRGZldnBn?=
 =?utf-8?B?MFNydEl6NVdEcmNudkRZMGxHWVdoVUVmb0J1SGtkOHN1NDVyMG1aYUNQZlQw?=
 =?utf-8?B?eFRBakk2UUZzMEx5ckYrQ2l6SEpQOCtwOGluUEpXb21QTzVic2ZseEMrRnpS?=
 =?utf-8?B?bWpxRFU3Q3RRWWhuRHgwYzVGQkZzak5Vamo4YmNFZDI4UElkUkhxcU9jVkZH?=
 =?utf-8?B?aGoxS0pSVnV0RTl5RzBacUNlMkU5Z3ozOGhMRkd1UzhKeWprdDFvYXdRemN3?=
 =?utf-8?B?VFQ5RXNvWDVjN0NVdXcxR3k4WkM1aHM2RHQ0V0VmRitaMWlLZC9hVnI2Nmo4?=
 =?utf-8?B?bUNUbExKMTNrZWIxWHZmZkZTOEl4eW5Yb3NleU5GWG56ZDNuM0p5RWk1cmJo?=
 =?utf-8?B?alQ1TVZMVkJreUVmeWtaYzR2Q0ZNdFhza0NPRGxaUVRiMEZDNzh2YWdRRmJV?=
 =?utf-8?B?SUFTeE9aZGxGQ01QUzZTS00zZEdkbWt4dHp0SjltYzhJcmRNRjdLdEgvRVNH?=
 =?utf-8?B?dEtpZz09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bXBUUlg4eXBKUHdDRlVqVkx3S005c3poSSszeEE3czU2QnRNWWRWUzZQRWs3?=
 =?utf-8?B?NXZ3YUhRMkdXZk05ZDhKb2JoTUVqRm0wT0tGNVo0WDl0RUZQaUJWV2t1aDVO?=
 =?utf-8?B?WjNSSlljSS83STVYa21zU1FNTWsrbm9IQ2cyU1Vrc1pUSCt3ck81eU5JSk13?=
 =?utf-8?B?ZXJxaGFXT3pMUTBwYnB2UkVTZEFCdSs1bHprS21NaHJJOTFTU2xrS1RFK2ox?=
 =?utf-8?B?RmRXY0ZzbnNXR2hmYTNxWGZPYzBzbGRFT0hPNTA4NXNHQlFnckovT3dQU1do?=
 =?utf-8?B?dmZ2Q296WXF6S0p2NTBaUHgyMWFPcmRYelpPT0dreDNrMjFJeXIrdTF2N0dw?=
 =?utf-8?B?a2didDhpNTFrK1NrZkNjeS9YbTFtWmw0UzhMRE9URjVBOUROVnVlMUM4eGlW?=
 =?utf-8?B?d2k0U3dWZmowV2hhSHhwKy9qUTk2OXppS2ZWa2g4ODRpM1NZeVcyUDc3b0pZ?=
 =?utf-8?B?L2x6RXUvb1lmMjdwK0ZkSGJDaXNUSlNpd0t4M0xhQVhMYnRkbk1zM29SeTdw?=
 =?utf-8?B?dmd3THN6ekVmWjRIeEh6RTIvYmxlRDJaVkJrL2V2dFRsVi9wS3dLc003WFpV?=
 =?utf-8?B?Z09OSWs3aStJREFWOGZpb251a0RHQyt6dnlRQmVuNGZCTWZ2cFY0M05aTFM4?=
 =?utf-8?B?OHo2SEl1djJuTStiazRtc0dVYzJYL21ZcXBjS3BtNlg4Tk51RlBadUYrL0lG?=
 =?utf-8?B?bkNMMWVyTUhWVFBLSGVzRkpwaHNJNENwZ0xheVFhOXdod29ZTzk0Q2w5YVJa?=
 =?utf-8?B?ZHpmTkh2UTZaVnZRNmtrLzZOVVhBc2wxaVdvYkVqT2JZY2FraHlWd29PWG1S?=
 =?utf-8?B?a2pWZnNzWFZNdnRvVVhFeEJsSy9NY3ZpUVh6OW5pbUpVUHFHVnVqTUE0Z0ow?=
 =?utf-8?B?c3FNcy85UmR0UFNJNjg5OGUwUGl2OEtlZThaUXBQVXE5MFZxK052Z0Jqbldo?=
 =?utf-8?B?d2tCN1ZyUXpQeHFVeFBMNGczd0ZKUE83Vng4NnVyQ0RUVUMzdVF1VGtxY3pj?=
 =?utf-8?B?MTd6SHZBaUJPN2tkTlorRVhDS2U2RHg0V3JsOHFtaDB1M055VENSWXVRMVZk?=
 =?utf-8?B?Z3dCQ1pmSElRRzRCYm90eXM2Lys4VHlzNWRJNWp2NjJyTEVNZnJGTEtDNnRN?=
 =?utf-8?B?cFlyNyt5RVpRN0JwamlaUHNMNFhsSUJBT0NpSWppdnRjTm4xbnpmU01uNzkz?=
 =?utf-8?B?SmZTSXZUUExUVmhoT2llUGJxY1ZGMHYzcUF2WGNvYWZXcnE0dDRRcElXRDNO?=
 =?utf-8?B?bnBNbGtpZmg5VGczQ1grWUpBT1Nzczl0SHEycnJxdWVSNHRBSTFELzlwcVhY?=
 =?utf-8?B?V1lYeFZJWHVYVlRpYjU5dU5DVVllbXFWUUhkbUw4OTdLWFEvakJkVWFjcGdZ?=
 =?utf-8?B?YWRNZTNJTGlCZkVrakoydUxDS21IQjZPL3NYU1lSSks3bFA4Z2hzTnhIdE1B?=
 =?utf-8?B?eGJydDY4MTlQMDE3RzhHYUVJeXVEcHBWYjU3TnZOSlQvamdTbjBOalFuSTNp?=
 =?utf-8?B?OVBzYStxNnpOWXRTYjJ5R2FienlRQVdQbDBUMjhGZ0VPRnVCQkRZWXRLS0ZH?=
 =?utf-8?B?M2FVTWtTN1gyUkliZWI2b0s0WXJoWW9kUWg3RGlvYWYvMkEvMkc0WUVsTjI3?=
 =?utf-8?B?aXlXdWRnVTkydU5nVlFEMUFYUWUycDBEQ00vNDN3a21XdEE5a0hzNU1TMEU5?=
 =?utf-8?B?bDIwdUZ4Mk1zTCtKME5ITkF4Q1pOekhTSjNWam1FK3U2N1o5eWF2dThzY0xW?=
 =?utf-8?B?VzlRNGNLUmRoTzlFczhvMGlZZ1FnL2Y1NDV2OGo3VDd4K01pVlBVUWN1MnFE?=
 =?utf-8?B?eGlvdGpycVRPc0wyLzBUbzVGWGZMYVh4eWNMWjczZjlMbFM4cEFvZkd3a0JD?=
 =?utf-8?Q?L9/8SdJiwMbuh?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 198fc16c-a26e-48d8-6eea-08df5434742f
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:33:57.3814
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR05MB10196

U2luY2UgY29tbWl0IDMzZTUzZjA2ODUwZiAoImRtIHJhaWQ6IGludHJvZHVjZSBleHRlbmRlZCBz
dXBlcmJsb2NrIGFuZApuZXcgcmFpZCB0eXBlcyB0byBzdXBwb3J0IHRha2VvdmVyL3Jlc2hhcGlu
ZyIpLCBzdXBlcl9pbml0X3ZhbGlkYXRpb24oKQp0YWtlcyB0aGUgbnVtYmVyIG9mIGRldmljZXMg
YW5kIHRoZSByYWlkMTAgbGF5b3V0IGZyb20gdGhlIHN1cGVyYmxvY2ssCmJ1dCBzYi0+bnVtX2Rl
dmljZXMgaXMgbm90IGNoZWNrZWQuICBBIGNyYWZ0ZWQgc3VwZXJibG9jayB3aXRoCm51bV9kZXZp
Y2VzID09IDAgY3Jhc2hlcyB0aGUga2VybmVsIHdoZW4gdGhlIHRhYmxlIGlzIGxvYWRlZDoKCi0g
Rm9yIHRoZSByYWlkMTAgImZhciIgYW5kICJvZmZzZXQiIGxheW91dHMsIHdoZW4gYXQgbGVhc3Qg
YXMgbWFueQogIGRldmljZXMgbmVlZCBhIHJlYnVpbGQgYXMgdGhlcmUgYXJlIGNvcGllcywgdmFs
aWRhdGVfcmFpZF9yZWR1bmRhbmN5KCkKICBjb21wdXRlcyBncm91cF9zaXplID0gcmFpZF9kaXNr
cyAvIGNvcGllcywgd2hpY2ggaXMgMCwgYW5kIHRoZW4KICBkaXZpZGVzIGJ5IGl0OgoKICAgIE9v
cHM6IGRpdmlkZSBlcnJvcjogMDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BUSQogICAgUklQOiAwMDEw
OnJhaWRfY3RyKzB4OGMxYi8weGJiMDAKICAgICBkbV90YWJsZV9hZGRfdGFyZ2V0KzB4N2M2LzB4
ZjQwCiAgICAgdGFibGVfbG9hZCsweDM4Zi8weDkxMAoKICBUaGUgc2FtZSBoYXBwZW5zIHdpdGgg
bnVtX2RldmljZXMgPT0gMSBhbmQgdHdvIGNvcGllcywgb3IgbW9yZQogIGdlbmVyYWxseSB3aXRo
IGZld2VyIGRldmljZXMgdGhhbiBjb3BpZXMuCgotIEZvciBsYXlvdXRzIHRoYXQgc2tpcCB0aGlz
IGRpdmlzaW9uLCBzdWNoIGFzIHJhaWQwIG9yIHJhaWQxMCAibmVhciIsCiAgcmFpZF9jdHIoKSBj
YWxscyBtZF9ydW4oKSB3aXRoIG1kZGV2LT5yYWlkX2Rpc2tzID09IDAuICBtZF9ydW4oKSB0aGVu
CiAgY2FsbHMgYW5hbHl6ZV9zYnMoKSwgd2hpY2ggaW5kZXhlcyBzdXBlcl90eXBlc1tdIHdpdGgg
dGhlIG1ham9yX3ZlcnNpb24KICBvZiAyIHRoYXQgZG0tcmFpZCBzZXRzLiAgc3VwZXJfdHlwZXNb
XSBoYXMgb25seSB0d28gZW50cmllcywgc28gdGhpcwogIHJlYWRzIHBhc3QgaXRzIGVuZCBhbmQg
Y2FsbHMgdGhyb3VnaCB0aGUgcG9pbnRlciBmb3VuZCB0aGVyZToKCiAgICBVQlNBTjogYXJyYXkt
aW5kZXgtb3V0LW9mLWJvdW5kcyBpbiBkcml2ZXJzL21kL21kLmM6MzkxOToyMgogICAgaW5kZXgg
MiBpcyBvdXQgb2YgcmFuZ2UgZm9yIHR5cGUgJ3N1cGVyX3R5cGUgWzJdJwogICAgQlVHOiBLQVNB
TjogZ2xvYmFsLW91dC1vZi1ib3VuZHMgaW4gbWRfcnVuKzB4MjlhNC8weDJhMDAKICAgIEJVRzog
a2VybmVsIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSwgYWRkcmVzczogMDAwMDAwMDAwMDAwMDAw
MAogICAgUklQOiAwMDEwOjB4MAoKTG9hZGluZyB0aGUgdGFibGUgcmVxdWlyZXMgQ0FQX1NZU19B
RE1JTi4KClJlamVjdCBhIHN1cGVyYmxvY2sgd2hvc2UgbnVtX2RldmljZXMgaXMgb3V0c2lkZSAx
Li5NQVhfUkFJRF9ERVZJQ0VTLAp0aGUgcmFuZ2UgdGhhdCBpcyBhbHJlYWR5IGVuZm9yY2VkIGZv
ciB0aGUgdGFibGUsIGFuZCBkbyBub3QgZGl2aWRlIGJ5CmEgZ3JvdXBfc2l6ZSBvZiAwIGluIHZh
bGlkYXRlX3JhaWRfcmVkdW5kYW5jeSgpLiAgZG0tcmFpZCBpdHNlbGYgd3JpdGVzCnRoZSBudW1i
ZXIgb2YgZGV2aWNlcyBvZiB0aGUgYXJyYXkgdG8gbnVtX2RldmljZXMsIHNvIHZhbGlkIHN1cGVy
YmxvY2tzCmFyZSBub3QgYWZmZWN0ZWQuCgpGaXhlczogMzNlNTNmMDY4NTBmICgiZG0gcmFpZDog
aW50cm9kdWNlIGV4dGVuZGVkIHN1cGVyYmxvY2sgYW5kIG5ldyByYWlkIHR5cGVzIHRvIHN1cHBv
cnQgdGFrZW92ZXIvcmVzaGFwaW5nIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKU2lnbmVk
LW9mZi1ieTogWWluZ2ppZSBXYW5nIDx4LXByb2Zlc3NvckBvdXRsb29rLmNvbT4KLS0tCiBkcml2
ZXJzL21kL2RtLXJhaWQuYyB8IDcgKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWQvZG0tcmFpZC5jIGIvZHJpdmVycy9tZC9kbS1y
YWlkLmMKaW5kZXggODg3YjI5NzA3ZTNmLi5jODY5NjZhZGE5ODQgMTAwNjQ0Ci0tLSBhL2RyaXZl
cnMvbWQvZG0tcmFpZC5jCisrKyBiL2RyaXZlcnMvbWQvZG0tcmFpZC5jCkBAIC0xMDgwLDYgKzEw
ODAsOCBAQCBzdGF0aWMgaW50IHZhbGlkYXRlX3JhaWRfcmVkdW5kYW5jeShzdHJ1Y3QgcmFpZF9z
ZXQgKnJzKQogCQkgKiBzZXQgZGlmZmVyZW50bHkuCiAJCSAqLwogCQlncm91cF9zaXplID0gKHJh
aWRfZGlza3MgLyBjb3BpZXMpOworCQlpZiAoIWdyb3VwX3NpemUpCisJCQlyZXR1cm4gLUVJTlZB
TDsKIAkJbGFzdF9ncm91cF9zdGFydCA9IChyYWlkX2Rpc2tzIC8gZ3JvdXBfc2l6ZSkgLSAxOwog
CQlsYXN0X2dyb3VwX3N0YXJ0ICo9IGdyb3VwX3NpemU7CiAJCWZvciAoaSA9IDA7IGkgPCByYWlk
X2Rpc2tzOyBpKyspIHsKQEAgLTIyNTYsNiArMjI1OCwxMSBAQCBzdGF0aWMgaW50IHN1cGVyX2lu
aXRfdmFsaWRhdGlvbihzdHJ1Y3QgcmFpZF9zZXQgKnJzLCBzdHJ1Y3QgbWRfcmRldiAqcmRldikK
IAltZGRldi0+cmVzaGFwZV9wb3NpdGlvbiA9IE1heFNlY3RvcjsKIAogCW1kZGV2LT5yYWlkX2Rp
c2tzID0gbGUzMl90b19jcHUoc2ItPm51bV9kZXZpY2VzKTsKKwlpZiAoIV9fd2l0aGluX3Jhbmdl
KG1kZGV2LT5yYWlkX2Rpc2tzLCAxLCBNQVhfUkFJRF9ERVZJQ0VTKSkgeworCQlETUVSUigiSW52
YWxpZCBudW1iZXIgb2YgZGV2aWNlcyAlZCBpbiBzdXBlcmJsb2NrIiwKKwkJICAgICAgbWRkZXYt
PnJhaWRfZGlza3MpOworCQlyZXR1cm4gLUVJTlZBTDsKKwl9CiAJbWRkZXYtPmxldmVsID0gbGUz
Ml90b19jcHUoc2ItPmxldmVsKTsKIAltZGRldi0+bGF5b3V0ID0gbGUzMl90b19jcHUoc2ItPmxh
eW91dCk7CiAJbWRkZXYtPmNodW5rX3NlY3RvcnMgPSBsZTMyX3RvX2NwdShzYi0+c3RyaXBlX3Nl
Y3RvcnMpOwoKYmFzZS1jb21taXQ6IDJlZTc4ZTk2Y2ExODk0Y2JmZTAwZWZmMWU0ZmYyNGE5MzIx
NTMzN2YKLS0gCjIuNDMuMAoK
