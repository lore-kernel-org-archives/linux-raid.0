Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077588;
	b=p6XjeUwpMK+DfEDvjgg3h3tx5vuLZWXFiXnbLBIpQktuzJlwjEfoabUC0rOepANc3PmG
	 iCe1JMYYmHUYUYmvtRtF9LhvQe+q2orhB+Sbnn5GG8HwPRCB87SxjgJ64nUnlohw3jpyn
	 2RyszJilRtDCkU11JV9EHU854L4Fs3kHbEHaMysqHMBTMxsRgd+Xx/k2dCxGPLIhIhimY
	 YWuwAgkoJ+M3ROee0IxIu4SkA+LGsNbYJcYjuaoPFENIG1C8VUSy15HgEssgqc+cqUxvu
	 muhIukNG2v2Zl99Jz3qom7DM04GZyfNq22iyfX56hiEcB1Syt3+kg/Q5yUsSqGiaJRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
	b=BJmK8l52k18GnfoyKH8rmqAEGISs/VYfQtxEKk6/df9TpooumLFFpMKDL9MpZ5LIVO29
	 703FSScqMxPgE5fXOF064qrZajMjk/yteOIF1mycZr/D2ezwreObGTOBkCEt8T2tF0k3F
	 n1SaOkKuTwl2GuqFyLwsHxhxmrn8t7Zp0rpWc9hZlpTx8KWECcUbvAakktK6VDJH3lpXs
	 xLVoNr0U8BgwVcHOmSkt3DkrAg3va01eMky6shKtOxPFNnluMnry3YqpEk57grwhdiEvY
	 9dhstkHYmeItA9YzEjoa8T53sgYbzfA/bRzHQkdARX/gDobRkF61anQsyo9DJg41P8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pt2/e7HI";
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C93C606A31A
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 12:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C93C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pt2/e7HI
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d59aa5d2so11122286d6.0
        for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 04:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077587; x=1797682387; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
        b=Pt2/e7HIoKPyn9Gh6V2v+yMpj4uopcxuDwDw7c2VrEZjBoP9SRUmhdBPLALvbZ3NKi
         Vi+JDZ4BxB20cfWo0y4o3ldkL/53GTKLWrhGHmkRYM1ldZXdygGNsR52lCqijNg0nWwL
         fe3wGSFnPgSh94x1ZuI/sKBgCD8xJ3/eZIGM8hvNEEnRzw8A02IWuTs0S+eJLmN84qQa
         2bi3wb+9c2XyHU5rh4wH3EKwCtTKsZVjgGMEReitj4ft+DvcLHdVG4kuy8SEN8f9uiut
         rl6aY/s9GZ5o8LVFMqbnaO2K6c3SB8pO0+I/jOMnl2HnV1S/uWRwx9JK+Vl2A5VfzHpQ
         LKRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077587; x=1797682387;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
        b=eL8/j940hF09amXagsawjsdh7mr0zPDTCaFW/OGb4Mjk6XXXZfwJ1WW2fv99ny+NZq
         tkYVwc2LsErMojHf5PPNtaMnwL/pULUIZbPgtk8cQXK1S0V1T4YOgXdZTeqoXKPiSFmm
         /OiIefJ/qmXGEbnlYiy7tuT/cOUSFkisPzULHrjeZUABbeFwuQWJSgWqoRf30NzGgcmB
         OR+VLpvN331+ozae0VYK+nIPfy/OaqR7GgEEppAk6WEqrCXEtQJbIqYX5+ld+/U2tJtr
         Qw55TtaxPr4inUbuyqR9IcMTUhbkP+CrdLtEpba6R93tFs4Iri9tG0A7EwKKMIfhdGyL
         T+Bw==
X-Gm-Message-State: AB4q+uGSQj1JMMCzneKIQgFYBMNIA2vdQQcgoszUZriRpsUMaHc8hKJ7
	4lSR1K3G5wdt4K2PiSGPVU36rSd0bPGg+CUOfkKGlhZcsiJZ+IghQjFtzODc01SV6/U=
X-Gm-Gg: AZFdTZfA58skWu0N7Fi3UKuRJGTgsYNNpLOlMWBeYCsQyT1H0iu6zbYHttMI/mYYrQI
	AcZxJ3ZBT6WZbQfVNIUusg5hpD30sGKbWnHM62NXMGkJpf9P7a/tTR0j0/VTjZXD1MMqgCPFVCY
	TUV1LFBQUMlP+DbpaTg4vTf2ko4E94C2babuqVXAxQ4rb75zI/lYedhtSdrBkO2XrexAsUEt6FI
	mhUiQ0ve55ujr3Op53X79ohITeoGIM1loQOVehlv7A/5G1MVqIp65MxhhlDJfLNNmzeUeeYaKQj
	PTSt67AGXj7hAbIsUCFOE8nEp65cSVg0cUi69aSt9T6/1xBThB3FpwA6HYos+tt/1XWjI2OaRYt
	VOt1PfRqm6RH3W31LJ8rJVKs6jPaeUn/e/xCT3PtNlijgkM8pCxNVKTMbSbwunfoEmHsS4KdveI
	bOWm3VWW4raj+iOEDZMvCC61BXZAIPl8flgL/BR3pTkQY5B8wKqfhFYqkY5dawFR87l9HXVeWPx
	ga7UtMDezi5isWn8F1TmExrrU83txjGJhCVpo7FPfp8dC6PMattZIybeYqIc0Exc/Qy/oUQfH6n
	1CJYIfrSy0M1RcyFGhEKPLQRwX0CAp8cSRy79piJWra1dmg1yeIIsTV6qFnbJ2pNIuKW/7ATnVS
	Q+GBr9LrfwImt57kRqxJoezMUrS5P+pb6M6LRrcE2k5djZlnPc3iiMvgp4qrGN9zNm5N5NN3pBY
	j/i9nn8Vz0316bXQA6zoNZv8mzkzf+0CX/dnK3Kfkow+ZlhFKS1/EORB1j43WqVRdMW5jyDsjh3
	fHq39zqymqlg8RtyC2xTYu0HsY=
X-Received: by 2002:a05:6214:3981:b0:923:e17b:2a27 with SMTP id 6a1803df08f44-923fc1654f9mr9200016d6.56.1797077587178;
        Sat, 12 Dec 2026 04:13:07 -0800 (PST)
Received: from runnervm5g69j.4n01fk5nrslunc3sgarztqq3gh.cx.internal.cloudapp.net ([172.206.31.12])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ed03d2sm43841926d6.29.2026.12.12.04.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:13:06 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH 6.12.y] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 12:13:06 +0000
Message-ID: <179707758622.2374.10667347180266152145@gmail.com>
To: ylh440104@gmail.com
Cc: linux-raid@vger.kernel.org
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

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.

A user with CAP_SYS_ADMIN can set raid_disks to a large value through
SET_ARRAY_INFO and then start the array.  The size passed to kzalloc()
becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *), which can
require an allocation order above MAX_PAGE_ORDER.  __alloc_pages_noprof()
then warns and returns NULL, and kernels built with panic_on_warn=3D1 panic.

Move the existing device count validation before the allocations so that
such configurations are rejected with -EINVAL.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index efff5c4..8f09596 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -75,7 +75,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
r0conf **private_conf)
 	*private_conf =3D ERR_PTR(-ENOMEM);
 	if (!conf)
 		return -ENOMEM;
+
+	cnt =3D 0;
 	rdev_for_each(rdev1, mddev) {
+		cnt++;
 		pr_debug("md/raid0:%s: looking at %pg\n",
 			 mdname(mddev),
 			 rdev1->bdev);
@@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
