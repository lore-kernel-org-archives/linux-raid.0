Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291106;
	b=Bt6PBZtZ6ssuatAmBpyb05aSTtdJY/xP8EyDDNT+Kxm7Fp5mCAghmzYjdVYq0oCGYQPB
	 x/Z7A0F5conqWZqQcIKTzipNn/b/gcrgHTS3t+QUsFO6GdVdDYXXq2/5FI2Qj0/wDfz2+
	 jeDdDmlInkpC1Vw+aydsDnriCGGVCaVkpp9V/Eo5pCDvxAbGRJKfE95yDG/jLa9YRUqCK
	 AgDl26G+Lp2DJZQuDZ86RlYU8+BYBW9VQY5Uior8jnSQd89jZKi3sxee4w5bxj0c3VI++
	 AT2YbAt77M/lEMQwBtgw3ogoi8VJUP8gASCXkxzpQARu8knaaHKIc/ZRTxLU4g9ECaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JVaYK8nI0Zu3hdxJ07SKi92JrTw0GIW3sBBBulxZIiE=;
	b=ywrrSGi70wtbPo0V8w4oNRlk0bk6Ny9YQ09R4yGyYFecxp4QF+zK6kKmqfZLorYzPTlh
	 7CH8ASt92Zp2EEy6vs7yUItd+WRm1SG7v9yjHa2vgCn8wn09oETIzcPW3/NIURS1HC6Aw
	 u7zclp+vc31lrTXfCxWZxToI/ngickDtNN8gBy+LrwTSamSFx1xJDlVx7YjHYBmWwT8VU
	 /5dJqf5jpJxtdw3Y3kEMnixaq3ETeJGziYn6Ow0zhDyCYBDY+XFiVd93Rz1kwA1WB3bus
	 FuQRYkL3A9e76xzNR3mwoE3OwMpWNs+vDN680AaTYj+5a4X5iYjG+kIJrQSWrzpQvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUZ8WUc3;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738EB606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 23:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUZ8WUc3
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94a7badcc59so14531885a.2
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 15:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291105; x=1797895905; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JVaYK8nI0Zu3hdxJ07SKi92JrTw0GIW3sBBBulxZIiE=;
        b=GUZ8WUc37WbKfFwQiQjWAGRYuPBTWDnnelivIUo7r8R9XodGYzF0bRweXhqXXL9RB4
         rTmFi/A7HoxQhO4/Pn4/3Iaih8ytw4LLUn+Epbi6H+ksEWJxsCFBmQUVzrfVb0F9F0FQ
         1c7l0FBfOe0g8TqPdqarrypfrzy4qniB+S4pGfWwHLgIDttA9QWEi8F6j3s0YW5gl+kK
         mQbJ1tE6wqWfn55/94aJCu5kHOG6wF4J14PidKpE+AJEpQOp+0aOzH1MPYjY6/BKq1g/
         e8yojd24nDn7NKwbr4HIhN21Ikw2innK70kOFPWCTPcpxUR/igbODhyJUYG3du92Pc/3
         9aRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291105; x=1797895905;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVaYK8nI0Zu3hdxJ07SKi92JrTw0GIW3sBBBulxZIiE=;
        b=O9XJpvfPheDlOF7wjrZTsw6qm63HNmeBdn32wssdaKJPQjwrChhFNerNW7A3hBoEKP
         20WrCIHmfKHOp19QPlwpCh6u7+1Fh7kRNuZTwFFdFh4VlXDDcTFFXJRwGV4w1+1z6QKD
         Uo4t77fynBkrzyUOVdeXDpeF2uoTA8pyLQDvLCE+5S+skUTMLNUwcg4cwOS783es7cAC
         /vNiaN3SCaRb24Jzd/hsZjmG3w9BgoNUNgNksfrjRyT9fTFZTfk5Y+aBH6DTYl3QwgMb
         rMQZQ3StJYH/vnzPtb6m7Nq4tAyQd4DC51D/jjP19dWRV5Li0H5Rmf5gumoFx4nkkDef
         d7Uw==
X-Gm-Message-State: APuU4Z9Pbst0EvV4cQlKP8hr4fOW2BC4FAP0MYcxbQvxqzfIkVeAD+6H
	wh8IJfStEpDUs2mJknK0jZoJgHFutt5B+6XPmT/Vj48Lz6AzqwPimKUo
X-Gm-Gg: AZFdTZdVQuzuFeOlrqxDOJ4/mTrJGP4InzSVav+E/EPIcKdgTp4Tk8TxWfCFU/cjCb7
	Ed8TGVs95WDDo4nONU4k/lXH5/1j91CxYP4Wjx3ycOT7p9KYuXYZTUBUI+EjmKRYAbnKLrlmeFt
	gCQSRitJtPNPqqlUZH99YmrspiLijbBgpmGHA6toCSa/UJYZejVTKaxQ9SgY3kn8djMeqfqSX5E
	jPGtoaqEy1ZTtIy4LpEwyLEEdIx3yUcXAf0lDW5bwTdmcYDOE6H1SWInomWyIDnR5bJE9jm7kf5
	Y4TPQ1JRwU9e0T3V1fQJJMZ3epmBxZkUutyswyZplOcAgVjvfyAgkgxXldPEbtovbbQmYxOTJ2b
	mUzIOG+FL8zLtElaAeCekKI52Phw4MS5IFafgutKk4VdecWF8IjSgAIOrU0ETi8UHDWm1WAZj8r
	3HookqbJvPP1c624CROtYch810slxktq+Byg2cA8/6G40Y6Lr6emIIuKv7mHIDQwqs7eHDQsAMz
	qM8t5+k2JV9sAnZbzoHbK5i3hmMChhbT52FAF2u1DghB/Ly7UhnLnyz7gDXGm9XvtKR8Bwl1Qt9
	AgfyOKORwkXbAo2ikzjF/uuJOiGV717KEe5iypVvRZKdt5QZCjrqF+CXwtklZpyVbsnGR1aa0Rr
	yD8MM1RUMHR5rnlVWD6AHwM7R4itBy4XGovokJwrpxGTFtTHgYU3oY5sPG9ovPQKELa8eX58J/F
	p6wdy1YrW+An2HyW0ie80dbXJ+v1jZ8OMaWdkt3jQmf8qyBe8X3F4wibdgfr6eB52sa0as5aekB
	5FKSjcn+saW3mEpPg/KdPV8JIIE
X-Received: by 2002:a05:620a:6689:b0:94a:60b0:c36c with SMTP id af79cd13be357-94caebe9c78mr44906485a.77.1797291105392;
        Mon, 14 Dec 2026 15:31:45 -0800 (PST)
Received: from runnervm5g69j.kxqib1sbdzau1etf0vogw0zgpb.cx.internal.cloudapp.net ([68.220.157.209])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad653523sm37679385a.13.2026.12.14.15.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:31:45 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v2 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Mon, 14 Dec 2026 23:31:43 +0000
Message-ID: <20261214-raid0-v2-1@ylh440104.gmail.com>
In-Reply-To: <20261214-raid0-cover-v2@ylh440104.gmail.com>
References: <20261214-raid0-cover-v2@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>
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

From: Gregory Price <gourry@gourry.net>

commit 078d1d8e688d75419abfedcae47eab8e42b991bb upstream.

syzbot reported a WARNING at mm/page_alloc.c:__alloc_frozen_pages_noprof()
triggered by create_strip_zones() in the RAID0 driver.

When raid_disks is large, the allocation size exceeds MAX_PAGE_ORDER (4MB
on x86), causing WARN_ON_ONCE_GFP(order > MAX_PAGE_ORDER).

Convert the strip_zone and devlist allocations from kzalloc/kzalloc_objs to
kvzalloc/kvzalloc_objs, which first attempts a contiguous allocation with
__GFP_NOWARN and then falls back to vmalloc for large sizes. Convert the
corresponding kfree calls to kvfree.

Both arrays are pure metadata lookup tables (arrays of pointers and zone
descriptors) accessed only via indexing, so they do not require physically
contiguous memory.

Reported-by: syzbot+924649752adf0d3ac9dd@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69adaba8.a00a0220.b130.0005.GAE@google.co=
m/
Signed-off-by: Gregory Price <gourry@gourry.net>
Reviewed-by: Yu Kuai <yukuai@fnnas.com>
Reviewed-by: Li Nan <linan122@huawei.com>
Link: https://lore.kernel.org/linux-raid/20260308234202.3118119-1-gourry@gour=
ry.net/
Signed-off-by: Yu Kuai <yukuai@fnnas.com>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>

---
 drivers/md/raid0.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index e443e47..343ab69 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -137,12 +137,12 @@ static int create_strip_zones(struct mddev *mddev, stru=
ct r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
-	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
+	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
 	if (!conf->strip_zone)
 		goto abort;
-	conf->devlist =3D kzalloc(array3_size(sizeof(struct md_rdev *),
+	conf->devlist =3D kvzalloc(array3_size(sizeof(struct md_rdev *),
 					    conf->nr_strip_zones,
 					    mddev->raid_disks),
 				GFP_KERNEL);
@@ -287,8 +287,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
 r0conf **private_conf)
=20
 	return 0;
 abort:
-	kfree(conf->strip_zone);
-	kfree(conf->devlist);
+	kvfree(conf->strip_zone);
+	kvfree(conf->devlist);
 	kfree(conf);
 	*private_conf =3D ERR_PTR(err);
 	return err;
@@ -369,8 +369,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
 {
 	struct r0conf *conf =3D priv;
=20
-	kfree(conf->strip_zone);
-	kfree(conf->devlist);
+	kvfree(conf->strip_zone);
+	kvfree(conf->devlist);
 	kfree(conf);
 }
=20
--=20
2.43.0

