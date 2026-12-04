Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=64.215.233.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796411861;
	b=QwzN3RrpOfVXpQo2Eo9E15rxeoU9VXsT/j/KCwlY9dhoN4w9ilWcJDStwNk0gTtxwdXl
	 blQZlhkF10wM1Q1qM5Nsj98YuNhYCwKAyz9gvqnNnrRPe8KRaE2MrukzOlG6IL33VzU1X
	 sNFwFtTxwmoAqhaMe/av46Otpxsd8qony4WA3sshKPayPIQ0m88SHJE3rDz1erqFJCZ9J
	 KYt/+FRNUC//NzkpEt0IBMdKa6+n/SRRVah+/8VaCqkLk3sm9ln5kKsniZEI0FiHf2PNX
	 jLnTTgo6SxoLVSWH3BDC3Ewex+B/+oY28nQZMd2Ul1ecPgJLr+KHZ3ZdI85g63UMV9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411861;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
	b=HUbd45tpOlfe6lLbkoThf/mXXmGI3kgANWgxM11mj9bFrQ0c/BLhQ7+y/DPoSufeTL+F
	 YCXPIPKoWVhY/APGHHsA8DfWv6Kzw/4ObFEgOEBOLiHRerCPV5ihKz5KV72brTzU2l3mR
	 haW1hAiPiAtsoXLvC5yLnwLR/wXn4rm0+kEGAH52x55UCS1lV1S8EVV580u+5TJyOSjJk
	 UNpqYOI8Ej790El3R+Tm/7sjBtji+Ywi1P/xX+snYN18brVYn7XgES+8A0ADC6BkFyG8J
	 hvy/nRSQPqob2MypZudzcNvgF3P9SjT1vZf1lu4C8wHB9ESGNVzA47pxpqtiYwvU1sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=WvyZA89I;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=d8Uz8Fr6;
	arc=fail smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EF8606A322
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 19:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=WvyZA89I;
	dkim=pass (1024-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=d8Uz8Fr6
Received: from mail-ej1-f69.google.com ([209.85.218.69])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xZYmq-00000002Hs9-2ZjO
 	for linux-raid@vger.kernel.org;
 	Fri, 04 Dec 2026 14:17:40 -0500
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5207d70396so100680166b.2
         for <linux-raid@vger.kernel.org>; Fri, 04 Dec 2026 11:17:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411859; cv=none;
         d=google.com; s=arc-20260327;
         b=VST8r4lIS/ohMp5hO93/I/drFzbBpRwJ82+VYH83KIOZOvDkn1jmr0M/pN/lDhgUxl
          VqLiyRgOx0F5O64suca7c0zwPNJEzxucPV2F1gKt0I3LsBBjDWZq+fh7FZ5yD7TcdBuj
          J3SAOq+b7I1ERxL+u8Ee/yFx7+GV+s/bAC0x4eB0DodsY+MGYt40fUUw22mMP8qk97wg
          efotEkl5jfI90PjfU/3OnlbG/bFh9Z4wSdApOvc/F4CTkK0+BXqFzhzPUp2CKZvNnNdr
          L4+XOTnMFfsMRVMGqVvS9GCyCqE6/2sz/ay1K/txfxF1M7JsN8lLX6VajBjNSpGM6VrD
          DOcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=cc:to:subject:message-id:date:from:in-reply-to:references
          :mime-version:dkim-signature;
         bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
         fh=zndZNPCVKbbmW8E7yT4NWrtglBEaAwNgHXZBc+/xRQE=;
         b=grgxWtQVzpm++xl/MgTVmCbZ8xtigZoek0aj7TaDyWqpqUavMI9dlve0GDLZPUvwHT
          0SqG2dws/izZV1wFRxc6pgZX7m5ahpuzbjvVKCkBsU+FR26UPDD/x5QofbwgjfpkKxwi
          6QGUZP6tUcjAJd9lo/XGs+0S253xIa/LftS9U/g4c9AUHM/i4dh2dkT7J3pUebYE7nN8
          OOlRoLWzYfrCn4henFMWOcuHC4xyUDktQmeNwNFHOU7JLkoTPmGmHwAKxsFduqYdjWYY
          MdWxgeqCXbKRhmeT/3IB1pvufxokmZIEn4mYP8NXGRJSwXsTRk5/X3vNiow91unHos3a
          adMQ==;
         darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796411860;
  bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=WvyZA89ISj7kb2yerFCvDc16jfjMoI88AFpohSo7yBCv6030SucLOCi5opGNBI3Fi
  XvhHMGzQ86B83OXdde1NU5i7w39Yx14Go0ATAnyo5RAEIOmKtjCGay0QBVdLA1DgHA
  zwasVdv4M+wt5YbtFVd+FL2K5r5GV5yQ9btTYJ3kvfz1KaqttoYPXYkP4yhsu317D0
  FChibvakyK70PZaOfeykCHWBqM3KOx4RZQS0gzDcB0FIGm0NernBIfsOo+z2Smb+xE
  WUIsx6Cy8NXRQ2zF82YxUisiyoNF4uZL6jIOnwuiVbDzbTxaU4Kr3vSoB8frZs55xw
  /nnZy8WXfJXVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796411859; x=1797016659; darn=vger.kernel.org;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
         b=d8Uz8Fr6YRXTQRGHhMQGxJJNJwi5VxabCoU6lgiK2dC5zhkXPP2n8vCWJE16O0kOWo
          GREXy/83CgUyA2ARDmZq+rkOTMOvm3/xFDmhK24xjGbcP3k8YfTITl8N+hnyEV+uhcr3
          lCH682Ihon6SMni/qDw8xn0eV7etKYy4GR2Ps=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796411859; x=1797016659;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
          :subject:date:message-id:reply-to:content-type;
         bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
         b=pQCLOWYYkdTNkAwqk366bQ2rDsl76Ihy2Smg/hgk1S3kpPuGa/MNoMM7G5EsTAQtOv
          i2B+uK7LYRB67N9Jr56Uj2fkLpDXMHrrCYs2uuXyNbDFrQKTBE2g7TIhCuACD4WcLc5j
          ciau0Tf6IHf2V0Kk9utpTZuRXHCGUSzM03IM/xVfehjorevglakxeh/Rp1AeRpy9Ag4Q
          eaaxTL+dt3XNh7TlG0c/i7o4J/SDOmrcyq6IwgrGQ+10pMPXKu+chbxhIZjBNA7LixL5
          LGjD1pdeVg7czR3mZ8FpEYXFFcJCNiTKXopAU7pYYyk5ZbWBMXozka61AIYlCzPIgwYC
          nrJQ==
X-Gm-Message-State: APuU4Z/9A5EhwDFWKOkRBVc+mLX/fOFZ35yPUWRIH+bdl2Dyf8gfzYCC
 	WMSIQXnOmHii4l5YL9XlWz9ZAaYm8bWluAJkj5bWqBAjS9taQYp4gHAJTc5I8MxdI+oIA3Y4ZOU
 	okZ7NUTx+bYLnn8OD9vwoQ5R+R1p8M7xaUyvASN8WJet6xcXX9knIjD45srO2HUBPxlvvEbEkHt
 	B51KTvu9OZqePEZ2gVqbpiYVl1xyDbQSrsOU8td5zd04rLYHY=
X-Gm-Gg: AZFdTZcIS1KuyQNmV0k+Nil9qbOKMdaVt0ba9R5Vex/aIkZGbcKSJ2/GQJxWCHxC/pZ
 	iHCJohF8s81Hp6tFIVAlTa9qVSF//EgKv19BgIBbfSpC1k7jIzfdUMgCMeXgBRAmnOARuD0VNdR
 	4hJg6qM/cMG8lsKVuA9KOUlcPe26N8q8+fZANckK+AER4vCbVfY4rWRODp
X-Received: by 2002:a17:907:3f1d:b0:c41:4964:90b6 with SMTP id a640c23a62f3a-c5262542ce8mr229593466b.36.1796411859732;
         Fri, 04 Dec 2026 11:17:39 -0800 (PST)
X-Received: by 2002:a17:907:3f1d:b0:c41:4964:90b6 with SMTP id
  a640c23a62f3a-c5262542ce8mr229592566b.36.1796411859376; Fri, 04 Dec 2026
  11:17:39 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130193139.1401044-1-ehagberg@janestreet.com>
  <20261204174621.3475573-1-ehagberg@janestreet.com> <20261204174621.3475573-3-ehagberg@janestreet.com>
  <sashiko-outbox-250398@kernel.org>
In-Reply-To: <sashiko-outbox-250398@kernel.org>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Fri, 4 Dec 2026 14:17:28 -0500
X-Gm-Features: Aa3M54ps2AfZEkMsHSddXCBokZseOd16W42DdDQWYYAApoqsyOuQgAzycNg-ePE
Message-ID: <CAAH4uRA8SDHyXKmF3mPv99saOmS1M6c6E2LJJFk607dq6LiKjw@mail.gmail.com>
Subject: Re: [PATCH RESEND 2/3] md/raid10: re-arm in-progress bitmap chunks
  when recovery is interrupted
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io, 
 	Jason Chu <jaschu@janestreet.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026, sashiko-bot wrote:
> [Severity: Medium]
> Can calling raid10_abort_sync_bitmap(mddev, 0) and skipping close_sync()
> permanently leave NEEDED_MASK set on already-recovered chunks?

Yes. After an aborted recovery, a chunk whose copies on the recovering
member all lie below the checkpoint gets NEEDED back, and the resumed
recovery, which starts at the recovery offset, does not visit it again.
The chunk then stays dirty until a later resync, check or repair syncs
it. No data is lost, but the bit and its counter page stay in use, and
those chunks are copied again after a later unclean shutdown or re-add.
The commit message ("copied again later") should say that.

A lower bound derived from curr_resync and the layout would leave most
of those chunks clean. We kept the walk from sector 0 because it is
simple and cannot skip a copy. If you prefer the tighter bound, or the
md-bitmap.c approach from question 1 in the cover letter, we will do
that in v2.

> [Severity: Low]
> Is this rationale (and the matching note in the commit message) accurate
> for aborted recovery?

No, it is imprecise. For an aborted recovery llbitmap_end_sync() is
called with the array offsets that curr_resync maps to, and
llbitmap_close_sync() leaves the syncing chunks below them dirty.
Nothing is skipped because llbitmap syncs dirty chunks again while the
array is degraded. We will fix the comment and the commit message in
v2. llbitmap was not tested.

> [Severity: Low]
> Should this range-abort walk live behind struct bitmap_operations in
> drivers/md/md-bitmap.c instead of raid10.c?

That is question 1 in the cover letter; we would like the maintainers'
view before changing it. The per-slot end_sync() loop before the walk
is indeed redundant for the classic bitmap; v2 can skip it.

Thanks,
Eric
