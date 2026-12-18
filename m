Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596390;
	b=lqrgxW4tifg37uV8zLGQJ1TvIVGWCe8l1NP1shJZOEdQCIy0qoezumz9B60faHHBMBtN
	 D7MMvxKDd/eEC59ViWom7Ql98iFszMjZy7wWgREXbKoW8/w5un7zXHB6qO5EcuDJYvUu8
	 3KjKJEi3LHt/pLBFq5/bAK0NdIB5CUc7SLzbNAhosolK+4bgCsN8dugldrk5/XVobqZ+I
	 UQ23Yn/OCoZ46xHiZox41ikcQStMl0RajvckkxZolh3AoLejbJsI92AbR4DTz+IaYKMR5
	 yoG3fSoUSKaLSvIimZ6opCijBKXN1eYHakK6jSoYzkD5BKjjNlkyCQFbV9xwgvK0Jvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596390;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=Vbm71gzLUQYYCT2gcYatxk7ToaFUHNAy/k8WcklQYQ0=;
	b=v9AOtuEczvNQsJHa1+RveFSSwWWxqtJNunGBltgDgTSStlALCBahjC9oqlXzmCrVjbtS
	 5Uy1ibeituvWP14d9w5uF3raoWhRhm9C5xYi6qxJhskUajcHOAobQKlTA9PdKheaGdwSQ
	 08jdfJot+3yKLUpA9lBLKTwhQ61CGz6RywDFdRPVXKdZNM/+F8M9LRwLNF8NokH7qC2Qt
	 tk4WubHjQ8rcZM69kkY8kX1sN+hQ0AIzzEcafmwwi8exoi4R5wLM9gtLDh3q6s4h2WwXe
	 nsz5xEXkki5ZA1JIdmpBn5DpWIXwy2wfLiCHVSK+EsXOwuc9/IheMIvgGlMgiPVdt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="mVF/S2G0";
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254AB606A336
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 12:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254AB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=mVF/S2G0
DKIM2-Signature:  i=1; m=1; t=1797596387;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:axHUSTIbctxmGL791OqW5n764mM4
   xD21AIjc4Pxq0JTmuQ4yn7ZKpyH2xOO3bftMt8MJ/0wyk+eZngd0uIVJ1HouP4JTIwhOY0drYch
   Ce7X7qN81NXH6H5w5veRZEW9wflK/6fLHJSpLmHn5Z60aXK+5dLsY0hc+e7cxdqwwLRrphjltUg
   P5oM/SDy+gNwZAmrz88w2O5qmc8APRRTFrYmpZiS3zYszx9TJepYNwpNqU1hjPzuEa7JP0MgfOP
   UksltyWEbQbah2WTodB8EtPH9gKuYhfAaOwOLTo+rkHWzkSdbDa146q7wuZGhJMD/5wmOSozkCq
   oemv8swiuORe7g==;
Message-Instance:  m=1;
 h=sha256:
   UQIowVqJErrgT1bTRlj3rdniiMzT/g0Lq2OkPgWw/gI=:
   J31nh2gUF3SiwSI+ZNqb94UEYCLz4j6GAvzlBdCws4Q=,
  sha512:
   ryon8FVz+PQ3+LKXyPJkQzoBaOl/Jg1rdxmueulT4CANXnQab5Ab6SmlDIqZKuQGMiLRpnw5FwSInmS98TiNVA==:
   d2YncZEc8OFo0gTBlsxubp6PETPNlwG1T7Ntqg5Fi6Tfw9d+p9LsdmESZKljiCU4/XsPnxzkRShbOBBLE+NzbA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797596377; x=1798201177; i=markus.elfring@web.de;
	bh=Vbm71gzLUQYYCT2gcYatxk7ToaFUHNAy/k8WcklQYQ0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=mVF/S2G0P29I5grd0+Es1oDFUj1cXZvvH8uBdDkUnTwwoUIBtKkI94A+z09neEks
	 uxDRqLKh/SzCJElcC0gQfrWqxlwrGErRpkZl6YLyCMKp7FkFR6ShRXb1tQqJn3SbY
	 IKJkwGQRfjGOk0tJtvH8phP88uk0wbWm8+6/ftZVr/uvwYu0EMcNJgBhOH9Yvur33
	 QiQHvwZjY/kExgfl7GiGFj8VgVKYUvmpu7FA6nLmr17SVwBrmBx0HHOeNhysvgoLf
	 hcebBdkmvNaVTA7S6CFCrTjOucgOaBHcIVo+7jR83v6ik8nEchArRJEcxFQkRmNJ+
	 MaZzzrzeTawHYZu03g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M1rPI-1xgjr71bIW-006Q4z; Fri, 18
 Dec 2026 13:19:37 +0100
Message-ID: <e89f39ff-3ce1-49c4-9c6f-323b065cd06f@web.de>
Date: Fri, 18 Dec 2026 13:19:31 +0100
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Chandradhar Kumar <chandradhar.2003@gmail.com>,
 Yang Luohan <ylh440104@gmail.com>, Yu Kuai <yukuai@fygo.io>,
 linux-raid@vger.kernel.org, Li Nan <magiclinan@didiglobal.com>,
 Ni Xiao <nixiao@fygo.io>, Sasha Levin <sashal@kernel.org>,
 Song Liu <song@kernel.org>
Cc: stable@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
 Yu Kuai <yukuai3@huawei.com>
References: <20261214-raid0-v2-4@ylh440104.gmail.com>
Subject: Re: [PATCH v2 4/4] md/raid0: validate device count before allocating
 devlist
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261214-raid0-v2-4@ylh440104.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:da5n1h+3H1kxGVev7EZu4pT1Pie9UlysBk7q8Im0P6emvfPjjIM
 DCsY2ThT9Ia6nZ5jx46IgkAmbe7KYS3DQOvKiAVvlgRP/wq+YDJUWqm/ZKwUVx7ovMnfmtJ
 GRpEGLWA1tzapHIyVz+4tWFLbHrTcIFZCUDnTmw7i0+YaZR5C0CkvSfQ28rCBSZMBlm1fYh
 /UwnEtWcmDmuu6GDQwIDQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:QgRTNvPULUU=;uikMD7yKhqK25JKvQ4T4UR/dl/F
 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
 jYXnICJ+nFhnqYqR8qoTYcgZhzP4mQyBK

=E2=80=A6
> +++ b/drivers/md/raid0.c
=E2=80=A6
> @@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, =
struct r0conf **private_conf)
>  	}
> =20
>  	err =3D -ENOMEM;

How do you think about to move this error code assignment to an other sour=
ce code place?


> +
> +	if (cnt !=3D mddev->raid_disks) {
> +		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
> +			mdname(mddev), cnt, mddev->raid_disks);
> +		err =3D -EINVAL;
> +		goto abort;
> +	}
> +
>  	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
>  				   sizeof(struct strip_zone),
>  				   GFP_KERNEL);


Regards,
Markus
