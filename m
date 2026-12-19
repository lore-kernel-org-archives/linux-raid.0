Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651026;
	b=3k+JEFyDevsJnoThiX8qOgLhOOTCsZpUO++4y3NOETYRPttI/PZPS1FntdsRZ6SHDGkJ
	 J3IeHgZy6NL+rAm0qUxdNgzAp2tTLOLbuTTjd3ISN9YVnB2ykhVNk6pcHaBEmudte9GkQ
	 sr1MVelRIO4tzKS0geYMHSjgWvnZ1pIG70rss6HwmB6VvwSKXuiRWwLdBr8cBb8TSKvx9
	 i2QAsxGS7Li6VzKfYExnt0ZgHqshlZRJ3YMD7890IyrqAO4H5UWwVfL/EGjg+eIxIA1f0
	 ejZEz6zaEJldY0Fj1s9ZmUOW5xdrK9JWWd7DxiODy5/EFNA17v8xBWpJmwYcziGxUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=S0BYksvPKTTbZ827wENmMRnkgRi/aU9XU0obfOTc4l0=;
	b=0cz8pyr/JV5ReQwwCTG/BTOUe/i/8+kZEHPwGEUzgogYYwlz3lZSr14miwRNHbVWr4jQ
	 qUy5UFLuaOsUsDuLzbsfMJSgcPMP9dQ1qxnAgfwgIyavGuoc1XyhJJhFUBEPhH+uaFitZ
	 gTGMxJJV4cgAetaiQ5DSWruxprQjc9IBQRPnjsuiEa6g//YvLCoiiMA6byJ7Ac868xDfs
	 oOI3bjXLRDkvO+Q/eCbOKYQoPT3DFigGtYOrZkW+w0F2PWD5n0qg/rOQutcOIothNu03V
	 xBvKo0bSjEuOyVpIiv+nWEWbEn7ZwQr8ELfpO2fUAmNTv1i9YCVsf2g4leZE/nR+qlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYjOEQPp;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F72C606A32F
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 03:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F72C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYjOEQPp
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53644ab1f7bso23736431cf.3
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 19:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651025; x=1798255825; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S0BYksvPKTTbZ827wENmMRnkgRi/aU9XU0obfOTc4l0=;
        b=aYjOEQPp0E9pBuaquhrBCaLRpBGE/k96p9bdgxhiiDXXsFHsKawsvSoJdHggZ0cr03
         0VQTEXG/jc/TTQlvuRl/gppIEq331Jlsyz3SduAiIHJdSPZKbGieGcYO/0PDKp/uW9f5
         0GFADmgZgJtlzvtUNsjb+pzfgpEatr2mg5chEJ9ZwHIdZpbgbkWH5cAmxDP5JJVHq924
         xvkXsMKwv1weY/Bmc5rvnJkx7Zt37AExHU714R40jgGkmHkrqcFGyYcN4wxBDES9h2+z
         UZtNw4aiXgv7MBBbSd/ogLKEfS7duXwEgTTf+Sds1OC9pxlDYnTJoQF7C6tEhR2mMXWS
         FXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651025; x=1798255825;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S0BYksvPKTTbZ827wENmMRnkgRi/aU9XU0obfOTc4l0=;
        b=TpsT46NOQqjZyN+vq/bIyPOu8/4zJCpaPzFNbFTRq7FNUXHz0mG3b8h3/9byPV10iX
         XjpQsJCmUP33NjRKierD3fl/E0TmSIPggfslyZ9+0e0luuseiQ6NcCnbLe4CNz6OOlr3
         vS+FT67QJ8LSngmlphbX8DG6HXqbvLe5FjeiMbx9NGjeIMi0/KA3o92uuTA/GlSEhenf
         +mAxS9oKgXxJDMjyYrveWLbcacSm0Pwt34uEoVzOmsJdUwrU4aNUf3ksGclQfsE0Meo0
         2rmFWBCbzfsYPaSMPP5pyNlD4LJpTU5YDuorw/IfKw7XdTNI9weHmPQPN0TFu9Olbpnh
         heRQ==
X-Gm-Message-State: AB4q+uEL+giQUzcaDIEJXNgY2VyXp21U+wAsqCvhuFep9kg+kPlbQsxC
	tzdX8LARdWmhQafr4goW+wH4nOuOiCqnBadNpXP0FkZIZp7HqLUDvzL7
X-Gm-Gg: AZFdTZfAMQZittwBQMK4lwOSrYOmeKw2XHcZNrmJ7LMJ9c9hh+nzcyA2V/3SWD6IoyI
	cq+8OfKK5AZJZ7qBibe7oGvOunad24VB4Mu1tijjl9SkfRlmIIAiF2vTk3EGzrUXGZvAkl63v6k
	td6f3dyo0vyATOXXfvJb9ILw0FCeNJDYYK+tWsLwOlKe5yCUSFCA1XXFUpwm902EI3JFd6GMVUU
	PDnv1r3QCea9NMui0wfEoXcbxVkoNmRO+j9rl6967ADKXgLsSBCWu+GqobW7tlfAgKf/M9Pn0wx
	XRjOuV6OOAerFVTsczBMYQFeHGXcswHLK0glTD54CWE1JjMNJfnjpdhee9I10Uj7BFqWAHGTaQD
	oen7RwjGOliu67tAqzqZ0hiKZXlxmOBZhiWRHmN44JCoQCvodyQw4Aa8TWiJiJsizW6SzQounQ0
	tp3uNcWkVjMdM0xWRVqGfQo+zV3z/gt7TXMKyoPpsdJhjpN9nGdSKf4nlL7sA/KU14Dan2TPlzS
	TCGgxa5okxBuNfyhAkrZBvrPxEis+Kj6OycERYLbWvd6opSlIx6o6J7IcuWTaR5y+BqsTmOhCLF
	axnNaxhgWVSSCBcZ0LAHGkxyRbg4vHeSUDcta7Kpxpbn3EO6ezDkZ3EQyubYHVKmwNtxv3/rfOd
	BlT65/Cqx14dcWkgBuNA8T050ngQ7TJrPyJpdLQUgg2N70Xm0b/QTf6/u9VDkjBHehIw6Pxahtx
	BcAdy7xyBlauc2WFmxVYw06c58Yb6GEaT0fL7uEoPwzgJ2M+ju4lshqSNng/Ugfjue06s1j7M9I
	5LYjcoevVOPWHw9pWm+GgKpPg==
X-Received: by 2002:a05:622a:393:b0:560:21ec:18f4 with SMTP id d75a77b69052e-5606a62f6a3mr10282681cf.57.1797651024876;
        Fri, 18 Dec 2026 19:30:24 -0800 (PST)
Received: from runnervmee2he.ntzxwseytpkudfr5piyeebg5wg.cx.internal.cloudapp.net ([20.97.191.99])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm5160051cf.27.2026.12.18.19.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:30:24 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v3 0/4] md/raid0: backport device count and allocation fixes
 to 6.18.y and 6.12.y
Date: Sat, 19 Dec 2026 03:30:24 +0000
Message-ID: <20261219-raid0-cover-v3@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>,
 Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Both 6.18.y and 6.12.y carry the same two problems in create_strip_zones():

  - the strip_zone and devlist allocations use the kzalloc family, so a
    large raid_disks can request an allocation order above MAX_PAGE_ORDER
    and trip WARN_ON_ONCE_GFP() in __alloc_pages_noprof();
  - the device count validation runs after those allocations, so an
    invalid raid_disks reaches the allocator before it is rejected.

Neither tree has these commits:

  078d1d8e688d md/raid0: use kvzalloc/kvfree for strip_zone and devlist alloc=
ations
  cf5963d6781d md/raid0: validate device count before allocating devlist

This series backports both, first to 6.18.y and then to 6.12.y.  The
6.18.y patches apply on v6.18.1, the 6.12.y patches on v6.12.118.

Changes since v2: moved the err =3D -ENOMEM assignment after the device
count check so it is not overwritten immediately by the -EINVAL path,
as suggested by Markus Elfring.
