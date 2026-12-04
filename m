Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411954;
	b=UkW3ePjamQzU/l7PclDSAhgdWxbTlHe1lWBFSjtKzWa076vqMpDimHkVUVV0WcyoQPOf
	 H7IxJBzqiT8BXmUi+gZ7jg89Yatd8uc8iJoqkRDYUaIZ9knR7UvVljnyVDR2wSpIuDrR2
	 iJ7h/4UFYkGMz6jsL2YItRwTBSfiY7OjKpbJdKJh1fsrAU+U6SYgUdr7Iri/95YLeFrI9
	 kQkFPnPZsLATKABYhFy823YIcVszWLU0zTEwXdZwkMDOhGOPir2zRA7+LWwC6jzR2Upiu
	 XzVqb+3Swf27XsGgVsbnGipNVME3moP2epMwMPJFuNYdqaa0GCi71+44u5YcE+V8rIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411954;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
	b=3g2z4mP/8NnTnqKb5L6vOsWHy1p1huq5K7WSK1W4K9dQ0CzZ/LWj8AoUKTeNarpeVs6l
	 pzNHuFXbnBhjwwskhUIVMiX9sroCZ9hnu3zlbG4+AEkjABFhE4IOjUCrJW9pfErMQMyn8
	 hCP+mMuI8cmoGcENWm3fSxSymV7Q2i724mUkipm9G9eCMF384walodEgbRsCNlQWhHQ3K
	 WmSAafPCqdnU/1Ccj5J/M+i7LeG60pJx/DOqu/KK9cJ9RWvqjZVM2LOb8DlAeShljgdR2
	 lxxPKOv3Ndun0BUSpZWOreaU7KkT81pM69WbkLkWgn3mfQorV3tV5D72VIs5DvKFYug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=Cl6LxyHe;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=nl36R83b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD19606A322
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 19:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=Cl6LxyHe;
	dkim=pass (1024-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=nl36R83b
Received: from mail-ej1-f69.google.com ([209.85.218.69])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xZYoK-00000002I1V-3stS
 	for linux-raid@vger.kernel.org;
 	Fri, 04 Dec 2026 14:19:12 -0500
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c527175bb4aso86013966b.1
         for <linux-raid@vger.kernel.org>; Fri, 04 Dec 2026 11:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411952; cv=none;
         d=google.com; s=arc-20260327;
         b=V/+1ybB07IBnNWD6GkNmgfmOWx1K6dOdBJFI4jiJWTDlpdG5CRwR/4YnmP8R6GhuTh
          zdhdo+ZuDn/a18XpEb8a7B99t9sKSYRfBtbag3BAY/lsM32U5pz/mRJ8tDPtJ88CEzhk
          KLEp7wBIHAvmcYjTwTbmHmNmg4EZPeAXWskBX91x7Aj4NK4LIrBftxibwvrNkhOztVhc
          /Sg/gW8ujBvwvOGkYnqbT42NJUKB67BeZMwnTp8uY/1QW59hhogLKaC0ZCT2ushQhGnK
          rArPGzE/sV+TZlZkCrn6tYxhCVTySUSvZ8EYBnbjPHy7ZR3OUzhNO3YqVxVNHAwRixVA
          /GUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=cc:to:subject:message-id:date:from:in-reply-to:references
          :mime-version:dkim-signature;
         bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
         fh=zndZNPCVKbbmW8E7yT4NWrtglBEaAwNgHXZBc+/xRQE=;
         b=dF4hXgE0yg+TlA7otstJhTzXF88roM8UypqWd7VpKDja7Kv2J56hX24ecftoDnXdep
          RMsn8jree10l+NSvDmX3r11QoL3JgSDLQ/V3UR0Y0fcWwUHF6V+MbGj/5mYFoap0NXlU
          CilFJELk7LljA6TFsZHe3PS826Lkpt99iDzZYx4ttoj6GIaojF1eqwV7XAzOwMHWUu+D
          ONAH38TbRqgUwudf+pw4oYf45Hw8k9pqRZvi4jKZn53Y2FJJhzLmPnIoxDhyxDnUAp9t
          G66BYZQ+77FIJCv9L/2xN6OofksITHpn0zZG/gWEP9XtiMRmHbI/ALg/JIXcSbgGZMB7
          6lxw==;
         darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796411952;
  bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=Cl6LxyHe2+Dz1bhQRPhvjUCFxGjG2i2hfKNSpgzH7fKKJ+lmvuZYvsUPPc1oeirmZ
  DtmsND0r6XkHdenLj59zaFm60yQfptxvHgVp3ShEhusJ2vJS6QvMrnrjEdFbgjso+p
  ESeRykH9ypoIVgLB9IXXwBNDTYhXZieZy3aETB0AhnGK+e+couCndkGrkSU3P57vrx
  IUKecdeiXLL/Vt8TvMRjSP4w+7hGgha4M1Qlo4cez6jdZKEViM35zDYk97ZyfKdVUw
  ++zDsxKsVt1u7NOKzZVa1g5o9nxQD2hjP6Dem44pGW9SGKdqMTwp2A98IOHIqAbYMh
  yjgcmtdBhfUjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796411952; x=1797016752; darn=vger.kernel.org;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
         b=nl36R83buyJp4SP0w8fepmbR6/v0txXLdh7yE2UQ4SlngSxWkQkb0F6EavdF8ld488
          Di+QARLr9tgdzTnl7bYsA+MpGRtOrVNJpHfLwc+Mhbfo3O+BycucnO0Voh2Xo9xtV0Kn
          I3LX17y4lE/y7WQVGaNu3j4GVz4RwZA6LuYY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796411952; x=1797016752;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
          :subject:date:message-id:reply-to:content-type;
         bh=AbueKR22CfAsBMhuEN8QlKHC3mZnWmpKinMouxNzwsE=;
         b=EWeuE1fUWh5wbnfw+wammvl78S+Ieq+ivWo7cj46f2GGByPRpfuD4JNfUyj5H0RUzE
          b5j0LkQoice3R2KOPK+y7xkO/6ldNq4FtoKxGOfejh6yFEleMKx30V0C+OzFr4hyIb/7
          bAkfclC76Cr2l2sHjv4OZ0n51D/jMvnPIqApmDLuI4nQM2+RcGJWsRtWH0lEPBwraKza
          7A5+MqklBMF9K+lij6v8aWP44jf7umMC/h8Qaw3WoGMO6i+HXDBtG0fZX1+Kq2nVPuMH
          7VS7TFyxE2xl7l+x+b29bTAVL8DuYDqRoDaOmdN9f64f9P1WIjPBsD+VtOTDGg26ttMc
          bgmQ==
X-Gm-Message-State: APuU4Z8bsf8qriTysG3B9ashBZEsAhgTyTqjf0QteSA/iKgrnUmX7YJV
 	eLETgvU3yJzbOyryxcFpfCPoqbT84CcK6r+dBrEvT/m2prec2dF3E7SauwQK2c5+q/DrhA3diwG
 	eST3QNLaqrGZk5ibUUX/ZnVRUT0+EUxdavcx1057cIJbEp5lYVnbCoFjgtpF3K2NRjVJxYidy6M
 	FHyk9rvZKvggAuEe5z6BGz1OwK0ONckkhGfBgL
X-Gm-Gg: AZFdTZdRlzvLfyeukqxy2AC3EhJAHYefBCVPAsVmOjhJXyjAk9LY2R0vyhR3DnW0sqq
 	XkuZfy7sTecJhzBFsZbG9aIOb9Cv9Fy2kra8ajYfjlsq3IyOYhmNTJp4ixyByufp1aaD1VIDnf3
 	PVnlytkuHyOTNV/MOUfmzUqRsOj4Ub4Hz/RwIXmuwk7y/xFMSe+bgYLiOE
X-Received: by 2002:a17:907:3ea1:b0:c50:a7c8:9541 with SMTP id a640c23a62f3a-c5262002fc4mr221741866b.2.1796411951994;
         Fri, 04 Dec 2026 11:19:11 -0800 (PST)
X-Received: by 2002:a17:907:3ea1:b0:c50:a7c8:9541 with SMTP id
  a640c23a62f3a-c5262002fc4mr221741266b.2.1796411951735; Fri, 04 Dec 2026
  11:19:11 -0800 (PST)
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
  <20261204174621.3475573-1-ehagberg@janestreet.com> <20261204174621.3475573-4-ehagberg@janestreet.com>
  <sashiko-outbox-250383@kernel.org>
In-Reply-To: <sashiko-outbox-250383@kernel.org>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Fri, 4 Dec 2026 14:18:59 -0500
X-Gm-Features: Aa3M54p9XyqWohYJ7aH3aSBaZdkatd-uUyY1qhRjplsrxhV-KcV-JBpZ-I0Cjw4
Message-ID: <CAAH4uRC9h401NCjsoH4fkTXJnLHGvWAvC+HNxV1BUj78Pzv4gg@mail.gmail.com>
Subject: Re: [PATCH RESEND 3/3] md/raid10: keep look-ahead bitmap chunks when
  resync is interrupted
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io, 
 	Jason Chu <jaschu@janestreet.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026, sashiko-bot wrote:
> [Severity: Low]
> Should this look-ahead abort handling live behind struct bitmap_operations
> in drivers/md/md-bitmap.c instead of extending the raid10-local workaround?

This is question 1 in the cover letter. We kept it in raid10.c because
that is what we tested. If the maintainers prefer an abort-aware close
in md-bitmap.c that takes the abort position, which would also do it in
one pass and could serve raid1, we will rework the series that way.

Thanks,
Eric
