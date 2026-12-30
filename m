Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625966;
	b=b7ko5C0wrg7GZGPMU1lXtaOrL8aob5hSR2aR1jkHTwlGyvrXRNRBuIMMnm9L8HXuKyLR
	 FSemOxd3Hbn/fBRUNB1H8LgrzfQ5KVDLLGnHJJUClovrfx72jQRDjQ0hsgL80LDIqD3rT
	 JJqLCd6mvP4csuCfYSfrZugNWfXgjLxYVydsdOj2kyJgMy73vPXPIju0ZWAMvZmXmjWAG
	 /Fhi0PDr0+YaoQC1pHXqFGUFXc7xCeBSvx3ReAek+GEqQrHD/tDWW3B2FszjYUluYzQXV
	 /Gre/UI/UP7V23iGO5jRqHBPJtN0DNG/BNMoEA113d0jc5Y+Lfywf+vXyD1N58Qcs3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NHjqHI/IGM9JmC8pOOXyKb8qarVukCA2EWMLOp1D6qg=;
	b=PwCyh0ara5MEF66e/qZPv4YkAf7Sw3rv3Gc+zzclrG5t2npjluy6CPZcb0AmfiInB83w
	 UnAyTacLQFARRsLU0eAVWoMFGB0BM+N4/4mAfjhl6UZ4/MnQ7Qu9b9/DhQiuhT2BZ47Sk
	 RIOoHVVDsea3iaP8h9c2TYF/+FFerp05s3NHn1j9NiamO52EZhCwUR4prhCHiOlGXSdX7
	 cdIrXxodDsIxAlOmBMk8s/9csEjatM9MyqeKFgC5uj5fpIucWDYsSSvv/tu9rZKK4TVIU
	 C8jV6yNOpM46p5us20u00USnKtHr0c3G3CXdxOEjRdJ/L0+H7yE/WUnSTeNCppvEwsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=colossyan.com;
	spf=pass smtp.mailfrom=colossyan.com;
	dkim=pass header.d=colossyan.com header.i=@colossyan.com header.a=rsa-sha256 header.s=google header.b=FnDwGx4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6E6606A31F
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 10:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=colossyan.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=colossyan.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=colossyan.com header.i=@colossyan.com header.a=rsa-sha256 header.s=google header.b=FnDwGx4Q
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567aacc198so1018060866b.3
        for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 02:19:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625965; cv=none;
        d=google.com; s=arc-20260327;
        b=iEGQVpVzpRdRR+Ngha5DZvlW0fOd1RNqiv/xD9UXX1RTXgjmDKjHcBIC+LoMP2/HUK
         v4TYSvrxTtA/FqBo1BCIPjRuqr96ekNN8Ce9X4XhFRgzLrsMLJbhHUpH5RV+5UAE46kR
         ApRQds+cjFZ8DflYffE9zVf0J+jdsmbHsEhcHahqHGcttCe7G11fVr6VWv/9xt/mzpp4
         rAPHU1c84cJvjQ9+KgWngZK0wqJa8EARNgqFm6Q3ueiWVLHD4TRJuNuknz6mIcnI6I4x
         mz8WuDh2eO7woiaq9PpfnUXukzMrZwgGC4QW3wRYpcokWK5z4hh2cSZrq9wnxMWNyZe0
         vIkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=NHjqHI/IGM9JmC8pOOXyKb8qarVukCA2EWMLOp1D6qg=;
        fh=/ElD3jvJx/fjTTEDdD34EV8TP1J9LFi0lDAeFG4kMT8=;
        b=Gb1lHWJkOxVLXcwm/29m8DTan0ePfs5oVY+CZwRH4NmrrFbLO3tMnLr7OOnWCfyXaF
         HUHWr+AXR7Ws5Y0lkOGKU5zE7P6gygmoGymA0GnTGLNMC3Jn6ujGVpsrN8UFYIcu/Ado
         A4RYFFXkAZdQJsogmGQNaS36DylU5U0y1J571XaAq0XwBTnWYusmMAysZlrT9BQK8GgM
         UwnE5BrkAd1exiFBm+DVDIrJaLq9yiiKqu0l06aGtDrZwhJoDVzEvdfeSAFj5dwM4+z8
         4/VN+vOT+hLn8yIjs+Dk/M3M39drkaV1g42Cr8NLuOpgJbNCqGHt0a2KSv9IT6ZYoEbQ
         TyoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=colossyan.com; s=google; t=1798625965; x=1799230765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHjqHI/IGM9JmC8pOOXyKb8qarVukCA2EWMLOp1D6qg=;
        b=FnDwGx4Q/TRPqJC2ddub8sEcFWrkmESyXVjuiUWqnFGPN7UQ796TZ177R6aHIGc0To
         keRTGQg16C7uEg/+cLHXNqbmzaAnZGQ7Cw2dpx06ZdQf5q9RVbZA2WKTOA3Z2h4x5iLY
         MrgAkqKNm3XpPiGpAR4OQjIKeoiWY64HxR5vI2Eoo+PCWGjvZ9Q8YZrbbdRkcJd3NMLF
         E9d9x8Cu7xhEsJrU3vF8F16rYSsdAENPLUs4w/qKKPOMEZApkHqZNFGygz5TNZY0yKSE
         sm0uQHl21xH9zVNnb6txwOHu4gnx8WCn60CvyHQ6ySRjOH7nvwBowmQ73ghh1RFBL9Ns
         1agg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625965; x=1799230765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NHjqHI/IGM9JmC8pOOXyKb8qarVukCA2EWMLOp1D6qg=;
        b=KB5LPQC1x/uo4Eybteb2Ahc3G3i7uX9K/spi8IhLmEbrbsk1+tN+7sz2pFHHxOBDQ+
         IJIWajc7vZt4fbvttcTjBwXot3EoHoFUjgNLsVPloyWmgcJia3HYLU3fW7XVXWNeQvqM
         meGK15/d4hOPltVR+7hqDf3dRhB8UD4ZhCwvEC5Z/jhwxukycUFpe2XapkFlCuKJxQSZ
         xM88chUj1wkcw8AoMU25ENPlQI/4V6IKIxna8/tLHLGuW1Ez85pwsmo0FDPg77sOwYtJ
         CN93uN8cLTQaKE4XmBJlafTTdz7V0WN0zsWl5+iuyTFRcHb+2o9n1G4OyyGYTjjYlyZF
         OQtw==
X-Forwarded-Encrypted: i=1; AL+hErFQOEwfa4oGMJS+U8FADCiLI8jtl5NN804nQmCJfOXCLvgg6LhSszxJ05FM/rtLr8p7ma+6JUFOCf7C@vger.kernel.org
X-Gm-Message-State: AB4q+uFEd/ZfyEolgHQCyaL3a1NQ40Ip4fQLOewl7I804nbkdCmmiBiJ
	frI51DqwnJ8rwhJDfnTLJYO+zs/qGcIgKdKr9uFbkLRANYmSc8afcRmu09ao9n122k+ndZ8UWk8
	usmaHP3lu6uSHgEBqCSElm50G06iTx9qm0TtDCeCZ9Tsj0dA2G5183fs=
X-Gm-Gg: AZFdTZd+oY1LU0NoGOattJLMG9gd1C8voHHDETBbgW/auK9njOqDlsDtgTEgLYNIXhu
	unVmGZX0WEeaijC6PcZSynTl09pL1Fx9ci4apuVAhht3mKMmL39hrhytNiDPOcAX7wDW8ksv4Ao
	qBP9MDT5ZXLKRo6hzkEXFZ6DClbz3WFHjAcaxYfwZ7PTh4mahpu0ZRw1+BjTJrAqwvPAEo3lCMC
	Yi9f/2pBAh6SZ5CLOS7B2WMw3/41igKMdHKINJD2KhxPpeugtW06F4CWry5BImeTxeTT7z83w7k
	/i7J8td0mVLKXUZ80DfVSKzzyPFY86qEVe0InkUhCOZnHcZbfzWppWPuc1Yu1OsAda71muzaTWj
	oKfzcpUwbe/cQdUw8n45Ib7DqOmPzopmdC1kwpQDfCNn1/SYio2fZm3Q5wYPmT2fhc+etsyFIqW
	TuJ0w=
X-Received: by 2002:a17:907:5190:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c59ea80ebf8mr1418927666b.36.1798625964820; Wed, 30 Dec 2026
 02:19:24 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Istvan Ketyko <istvan@colossyan.com>
Date: Wed, 30 Dec 2026 11:19:14 +0100
X-Gm-Features: Aa3M54q2Wi3tFDdgUHAGKafNet6jC4pUULAojgGk-Age6TvT1IvlHexXBebtCQw
Message-ID: <CACxr8coixP+NqdUQVjcOFLG=j8O1ajx8Nq2eoRkogKgTQUGOBA@mail.gmail.com>
Subject: Re: [PATCH v2] md/raid5: set STRIPE_EXPANDING after the zeroed blocks
 are marked
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Yu Kuai <yukuai@fygo.io>, Song Liu <song@kernel.org>, Miroslav Cimerman <mc@raidlab.org>, 
	linux-raid@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Showta,

> The reshape stops making progress.  At that point a destination stripe
> has STRIPE_EXPANDING set and R5_Expanded on all of its data blocks, but
> not STRIPE_EXPAND_READY.

I think we hit this [1] on a real server, growing a RAID5 from 4 to 6 disks=
.
The reshape hung at 60.0%, right after passing the end of the old array.
I have not tested your patch, and I have not looked at the stripe flags,
so this is a match by symptoms and position only.

(Replying to
https://lore.kernel.org/linux-raid/20261226-md-raid5-expanding-2@snowrabbit=
.org/)

Setup: Ubuntu 7.0.0-15-generic, x86_64, 6 NVMe disks, 512K chunk, metadata
1.2, no bitmap, group_thread_cnt=3D8, stripe_cache_size=3D16384. dm-crypt, =
LVM
and ext4 on top, in use during the reshape.

The disks are all healthy: degraded is 0, there are no rdev errors or bad
blocks, and nothing in the kernel log. They are completely idle, but all
I/O to the array is blocked.

Position, in KiB per device:

  last checkpoint                          8999036928
  row that is part old data, part zeroed   9001673216
  current position in mdstat               9003766780

That row holds one chunk of old data and four zeroed chunks. The mdstat
position is also 4 KiB short of a chunk boundary, which would fit a single
stripe that never completed.

The reshape thread was waiting here:

   reshape_request+0x1f5/0xad0 [raid456]
   raid5_sync_request+0x42e/0x580 [raid456]
   md_do_sync.cold+0x3b9/0x8f9
   md_thread+0x9f/0x1b0

I then wrote "frozen" to sync_action. The kernel logged "md: md1: resync
interrupted.", but the write never returned, and the thread now waits here:

   md_do_sync.cold+0x709/0x8f9
   md_thread+0x9f/0x1b0

I/O to the array waits here:

   wait_woken+0x92/0xa0
   raid5_make_request+0x280/0x4a0 [raid456]
   md_handle_request+0x156/0x280

About 7 hours before the hang, the server had lost power during the same
reshape. After that, md logged "not clean -- starting background
reconstruction" and "resync of RAID array md1", and sync_action said
"resync" while the reshape continued. That looks like the problem Miroslav
describes in "md: check for a reshape before a resync".

The array is still hung, and I see no way out other than a forced reboot.
My plan is to:

  1. force a reboot and assemble the array, without mounting it
  2. let the reshape finish from the last checkpoint
  3. stop the array, assemble it again and check its size
  4. write "repair" to sync_action, because the resync after the power loss
     may never have run
  5. run fsck, then mount it

Does that look safe on an unpatched 7.0 kernel, or should I build one with
your patch and Miroslav's first? And is there anything useful I can collect
before the reboot?

Thanks,
Istv=C3=A1n
--=20
Istv=C3=A1n Ketyk=C3=B3

Lead Research Engineer
https://www.colossyan.com/

[1] https://lore.kernel.org/linux-raid/20261226-md-raid5-expanding-2@snowra=
bbit.org/
