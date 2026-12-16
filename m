Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428540;
	b=gyReCwB9iTobLNgJWB2fRKLdsaV2SsIMblNGN50GCTYFYCwMiibbdMHgiQcIVBnyNdfJ
	 sYavcWWhnpso41g4yuaJ82Szb9KgsI6yGtgo3ZZlhNKA9VOqRGtracgIe0mIFTcNJByjo
	 zEoV2lPw8k4La9mkws9ondBgCr+LiKpKjhNrhFCcslQ5+iq8D9sraZKpz9ECgK7P0dANq
	 cjlP0l9/bZFOqaqqpQbJ0msV9n0VTHY/pYMTFlQbu2Rqwa/KI+qJIHSMB9SVWYjc+rVt2
	 tko4BNdzIVBE+Xcab5Rm7ezUWMhOjejK6CrVTxjaJ5208LfapeqY2yluMMO0oEQ3uQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
	b=pLe1sGTrnGyd+dzJYKCk8SPGI6X6N3JXVPinWWl0kPcJkmgpLJ0xuW9e1557l+7xY38M
	 wKJwznAfjr3F7IhIlOlxHkbGtaw6E9qzvuda49/24D7AplOZeJWLjW0sWa0JYE9maTn1Z
	 EWz2JRbjbykaMkTZsmN8Du0MHWF4DS3EDusuNYJzZL+Iqrc/mP7018aOhlFWstbZPS/Ec
	 j92Ykh7gdiu1kB4tsn5KVPnTdLd259F35fhKII5vp2x2jrTI7zQ1XOwhvEpPSREcQF71h
	 1itZi2ddska56NTBhjECirEgX1A/4aY/5e9GpIj6S+FTGB0GWsu96QazPB0YqNvSKfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=Mz1ofT8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41823606A320
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 13:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41823606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=Mz1ofT8Q
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb20f5e97aso253445a12.1
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 05:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797428538; cv=none;
        d=google.com; s=arc-20260327;
        b=ChKa4s02se3XDDsIZtMScyJXXEPWTNcTCZACHN/UeaHHJqr/i2+CL3Hb13yPieKLvE
         KkqiMjBZcJBSlCD747PiCH0/1dO4lUrvJsY3JLGOpd+fIaDp/Y3YXdq9K4pcfC7L9pmn
         JvlUjcVgdRxyNyO3/AtVxksjYHDJCyu1NVqEYtdErbBmduLAjpKoxHymWDDZtKcUIL/z
         WrlJwmoV3KxEc9xnOvwSCfxtC6EYVfvtc7RP5raGMLM6py1sG1FNSQvcJEo4RBFj52BC
         xG6X9UMuHm0wckwAVTD9s3ASsjf3Tx4Lqw4KHZHUO3q1euT0v/7OP5D9r4hni1/puM1H
         KAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        fh=um4ISCxmyXAjXsEer+2MWnwqedNpx6AelSAu+NBFxvk=;
        b=RFPvX9rBnAShfEc8eAYOGsGsL0+vJt+sWxDXBjo6JGsaAWF/xdbsIFuxVcQ+9tXAap
         S4aLKq1SDavN4slj5uOogGct2NcSHD55Ym+N4Zzo1Fm15QGqV9uiiB0dbid7S+nAbC9V
         4RkyVcXzRyxGXCTlyUEVt32KykiX9M3lAGXzDHAs7paFKaeQRtYsA3QejpsP4LiclXne
         QaYoPlsXoPDO/+t4kEt45QisVo+HFYUR0csFxqCkoPjuyRRQTYp8Vc4nFPLPJi0WX1oo
         1CtJWCBkXSpQh/R2iCFVat/3+hmG9U1Usa1QaiP/Ep4DWP1zEgW35mEtnm1c7wDRyOi9
         S7kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797428538; x=1798033338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        b=Mz1ofT8Q+lgtx9TxNThrbT1zRYdqsUAC20DY35iF0vpIWR1Fg774RpzXmBNjbruQGz
         flp2fQP/X+58HgCaWO+OoB6uroWZ++go0QCx6wzOyg43f2yjM0hoB9/NOvdbNO216TvE
         AtypLh+Bp02p/WQJOhSx658Fq+KOIWWCM1u7ontRaV3w+OOBo5bBHESfH3iARCjrVOkh
         c3gXocbrZYVb+jWODhW1HyD9bqnTPP8Ifhztw8NzgbnkblHid0noLkyWq/yr9YC1HtR+
         j8mFdQRk5cD+coPmEaCCL8sYEOcjwEefxp98ogLPSoIuZuaJKmbKq5ToOvQq5eYFxZPH
         vHLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428538; x=1798033338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        b=Bbxujy1nTrBlqfoarQkb/sWoh5Fbh7t61c516+aybb/La3xgat8aTmG87j/pHlGegi
         Dl20wqoRLmTdl71amSgGRmz05JLVIx1XdRE2/i8ooK9HVwnE6IMfOiLsHP0Iw6N9Jr7m
         J7OLh2NmfTT2CeSNbWJMskouiXFYRKIhTn2MNn0fwpZ/8bSSXhaI2Si7Of/YHD/rbKJN
         1jx9FQLuNnsDtbf3MKeGYdCWqgaMlsSUyLwS6MxGwQVYf3vHyj1lWx/24R5aThr5A+3a
         XdwSYaGNyfkJR3rWzDoRRse2BpjY0+rKQoXQE5DvhMz+THHDY8cUS0LU013cRIShaISt
         EWzA==
X-Forwarded-Encrypted: i=1; AL+hErGEVDo7ICS+tHMZZbEO130q6PulUHldHolHTGINXy0VpYlP0Gt/f86UOImUEo8uyjiy/AcOzXWsInM7@vger.kernel.org
X-Gm-Message-State: AB4q+uFDanX01JPCgNrMO8ZLsFlV0sMroz4Rx1z2F31iJESiMjPOgLK8
	mnfakp7JKPgIXy/DKF+ugmiEG+QUbYdEo9jf0SOyWUQKivux0eid0lJO9o3C5MGA8RDBh8dh1xP
	a1W/JAIvkPoeWRrc8xtxRoeWYGNACS5Ugm61f9Irwgg==
X-Gm-Gg: AZFdTZcStO9IBCmTwYONgWZgoSpDRyJj/7IWXoZzRslMOXyWimsXe1t3CXJkLPfmt85
	JL7jEq2MKt6MRxT474VYBWuom2BobeYTlgB8A1sUOzBxywi+b85lM3AoA4iLqGBtUFvJ5R5krLn
	pXs475urTDx/eqZ3dSXQNnnb80JqRCo/bXKL59YBzPzpE6gzBTQ2dFUrG1NAR0TUnuLvgxMFKSJ
	S8hal2u4Rt4a1iSDWUIN80IPO99FcF/uEIfhE9W2iSPsoF/cx2SieP7btKuBHp643IaCulK+dhV
	NLp5TJK+kgBsZ03Nd7NO9cBdk/qrt5VQ72XB6CUc1JcolJa567XXePasyHss5MBgrFApj7GJI3V
	rEYTVOV8uZEgSFyAIG21xDIcJqnCXHw7RZ4WSr+HVq6+pQKbab8X7l/P5Ww==
X-Received: by 2002:a17:906:2814:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c566e432953mr281833166b.1.1797428537512; Wed, 16 Dec 2026
 05:42:17 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com>
 <20261216131331.GB3279@lst.de>
In-Reply-To: <20261216131331.GB3279@lst.de>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 14:42:06 +0100
X-Gm-Features: Aa3M54rz_3RSkuxdrqTS_nAcfY1aNY4nijirevScXEWmU07urWOE2kGqAaFqpzE
Message-ID: <CAMGffEn1SB8TVYRTJgiLfF3BQF0gvkEL2qi+-d_iAZ=0JRBihA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
To: Christoph Hellwig <hch@lst.de>
Cc: Yu Kuai <yukuai@fygo.io>, Song Liu <song@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Li Nan <linan122@huawei.com>, Xiao Ni <xni@redhat.com>, linux-raid@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:13=E2=80=AFPM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 11:49:07AM +0100, Jack Wang wrote:
> > From: Jack Wang <jinpu.wang@cloud.ionos.com>
> >
> > queue_attr_store() freezes the queue under q->limits_lock. For md this =
can
> > deadlock: a bio parked while the array is suspended still holds a
> > q_usage_counter reference, so the freeze waits for it, while the suspen=
der
> > waits for reconfig_mutex held by md_start_sync(), which waits for
> > q->limits_lock.
> >
> > Add optional ->suspend() and ->resume() block_device_operations. When
> > present, queue_attr_store() and the integrity flag_store() suspend the =
disk
> > before taking q->limits_lock and commit the limits without freezing the
> > queue. Other disks behave as before.
>
> I don't think adding new methods here is an all that good idea.
> We really should look into making queue freezing work for real for
> bio based drivers - i.e. don't drop the freeze protection after the
> call to ->submit_bio, but find a way to do it on I/O completion.
>
Thanks for suggestion, Chirstoph!
IIUC, you want to hold q_usage_counter until bio complete, so we may
need per bio work at completion in  a bi_end_io hook?  that would not
remove deadlock we saw above, so md still need some lock-ordering
fixes we tried in v2
