Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=38.105.200.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671335;
	b=i8p6+GLNkcOecTN7mG8R/QAtBoI4ox62KSz4rkcpvJHVGnoucRvY6lVu7xTUgtgOaY1h
	 Lfmo1UQmjDtXrnuaas1EJ3/JeMh+6enYm7U9Ld9cPl3oW8ScWghON3cF2O/3CyUO4FJ4h
	 VwJgv+i4vKhTx/jLGYF0ejK2SCL0V2hdxD7ibAKYI3+WAOpiIVKxG80ByWfHmhfblV5QU
	 8qZCAYaLhz08vXUnEmyOgy1FLkhhaaQ+qs4JVNp3neQwPhJpwDXbR5xF8Zfp+wn5tSnC7
	 xyJyI1FjsycYgDDixLEvD6CdVemhyDucW9ZvlhHaTRBZlQ2maFFgBzpzKm15RdADiIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671335;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
	b=APGgUVfQudZLyQhX1FkA5hvKFDkUq6nI+kr1oi3+ZMgRAXB9EqflSiOATsSCVnDFhpfx
	 vb64MEVL+Z3ZMJt2176NlO8HxSXBnWTFzeNKbOkChGk/OP+QZQIQiwNCiT7BtO5v3tcj0
	 QCDQZWGaudoAOhDz5VFI/V5t6nbCv+m5QSmvpUxdi5E5N6DD/4bL3afbNznoiSUKtoAo2
	 6JBtukDm44KqLa+8oQrN6F3KSaJV6KpPsOx8OeTWTU1RvUZaB6HJkZwUsy3K8w6DnL+Sb
	 mu6ZKKHW2ZXYfnWoByBj1vLBlLEI57hnq2KVeKXv83BtAJOszxr+sW+khU0EXtClsXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=y+ZBs8DO;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=S1t2sDzy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=38.105.200.78
Received: from mxout1.mail.janestreet.com (mxout1.mail.janestreet.com [38.105.200.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356CF606A32F
	for <linux-raid@vger.kernel.org>; Mon,  7 Dec 2026 19:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=y+ZBs8DO;
	dkim=pass (1024-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=S1t2sDzy
Received: from mail-ej1-f69.google.com ([209.85.218.69])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xaeHj-00000006L8h-06j5
 	for linux-raid@vger.kernel.org;
 	Mon, 07 Dec 2026 14:22:03 -0500
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c505ee610feso330087266b.2
         for <linux-raid@vger.kernel.org>; Mon, 07 Dec 2026 11:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671322; cv=none;
         d=google.com; s=arc-20260327;
         b=pJaN0LuGd2idKhR9jEspM1cnuq2UrHW0AjLwUj9qxec/85WbZI0XiPqkDdmvSbfKhW
          EWgHjJRNPn+kvdBe80HVGJeyX4TUSG84UFa9ogU3YHNPwG4pil3JcYv6NfelqzwkrhqN
          Nf+pBFWeS5wzQU2QQz9YFqFEnuoEzN7s+U/4XmqJbhi5Bb22zLYJ8xiN7wnY3j2lYneO
          8gw33SyVwNI1mjSkAdzKZq5LVhgtQ3fdcZd0AM0L2s3thk+R0cpH6ONOI9sHXGOV/CqK
          VkKacSkt+w76OxlerHRFNZO4k7apa7RQoEn8X5Z30n4jlFq5VN5wnL/Uo/GUWMI+UgF2
          YcTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=content-transfer-encoding:cc:to:subject:message-id:date:from
          :in-reply-to:references:mime-version:dkim-signature;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         fh=7V5r9tdU43HskmOV4ujvEokEWu7Mv5hraIMG+PjJBHE=;
         b=iTobv9L3j4/WRjDJViX1bSa0koTyMqysc2LObprBzE4pDGzc8PaAKTmBfnRKFno4+e
          2r2hvFvoi+rdEUHssI/kbEXZb4DS2cBy4sBjdx0Sv2LO0Fuf/wEBdhtwVYoUiog08x6g
          pG5eXOLMHY5oFki7KIZETSdi1RjodTtZuOKjKpnzy7eX+0L6AMNhTB99FQj149snD/7t
          m9vcgAtop6EPe2vFytDis/UdVZb/7Hkp4+A/sBZtI8mF4aGXHDUoJf2sEQTffGsGhH6S
          6lxMcW8xBOjApWWixJ/gUUb9+uoP3WOnnveby84CMMZr04Mkm5tNJ0n+9wJ/dc5nUsBL
          4lxA==;
         darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796671323;
  bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=y+ZBs8DO3NWm0WMxBPdrk8lCwJcXPz67UNMMcZzkdFnTJD3xtk2T53oBwgBF/ra5z
  i3w9x9HhIXmlOVEZkXDq+wQo1X2U8Fjkwrhyf6o3aA5+prv0VU7zpaIPqo4S2yAh8F
  hndrnOqjN8RrIMuHUGm5pXRb4iv5zLsZRy8e64yrj7aHW6OWEX9PtBotcO8uNNBkeo
  J+B7xU7iIX//cCSTGlgKtCLXuSDMX6iOlzpr9ziBrIH6M185/NWTKBaJKacl3nICFW
  QEf1TalB26kUly7JWD9j6DKO1TwKLScP4zvUYjn6RNWh1Ra9T5rNzwtQsQTJ8F1qT7
  Twg8I+hBUYSMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796671322; x=1797276122; darn=vger.kernel.org;
         h=content-transfer-encoding:content-type:cc:to:subject:message-id
          :date:from:in-reply-to:references:mime-version:from:to:cc:subject
          :date:message-id:reply-to:content-type;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         b=S1t2sDzyFmCtlB92XmWWRUXj0XGu4h2/BANHs0OBnSl2xh2HfYwEGkeo6pBl31ByHU
          +rNltyLYBAVCq/7clzxSJdrTH0kpFOEsMf4R9PwhAUf6kr+/6N5rKQNZ3VaWRx7+ZLWo
          21d16dySQ9k5CKe6QQUW7/mjzfhNrJHo0UTLA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796671322; x=1797276122;
         h=content-transfer-encoding:content-type:cc:to:subject:message-id
          :date:from:in-reply-to:references:mime-version:x-gm-gg
          :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         b=bVy13Hd5vKD6odfSArgFfVWGPMZSFOkkv3UnbKk7T9DF8qGr5ti5XcL0QcdpfTUslb
          QFPOgO2UozD+93GJbKpnkHISuScVIEe+hjFFxORoYpBcuVQ8oSP+eLDDioprfV9I1qaD
          /keAamMVp1YTpIOWoel7seBKuX0/3x8IZQ8Mkq0ae5jZ1ECpwrCNEodcnUflKZvOUz93
          PpkxL82spjYo2C4gU0W/wCNrGGw2gFVFt95WDMke4p1skKX8qsSCzlPFjOicQ3wRzCvt
          OJAg0ZvUZ4l6lmJb3qZUODkm07FTQDvMukc7qa4QJ8ycXO2PN4hw0BuXaB7Rgh5zvfGA
          NmiQ==
X-Gm-Message-State: APuU4Z+JR/P+mcxP656rjTzgDRPqcKqTIrbRO9iv9usM1KmuDnz0380R
 	j09wrdkJ3G7Uaiy2W7Z5DwD/J9HgFDS9S54bBCEZcCzlG9RN5C6FUdpUyViHBLOQXfnpOl5Kj3l
 	eAMNi0z3m5rl0+i17BHxvXJw1z+EN+LzFVepvxuBY88sdtkxAIO/vXLaPIgpRU0CMFpkd6NA6Vk
 	4cOwGHBl+03jWHrLg7fyPEDGVQ7vU9PZj1MvqZ7RtJ5VWUk5o=
X-Gm-Gg: AZFdTZcRgC2J+JZmr04A78BIPliW0v6rcealpHuWnMQ1iKDU/3j148OuFGh/tFaRcVS
 	MhRar+Qx3tAIsKFGa9VpIBh1GE1/sZJJomv04u1ZVEWIrT89/bUiIauAwQAk3tf4jrMT0oCGR9j
 	Ybjb/Up4MxfzyJyn0cCGXkjdGnLrX9Lf35zQ1pJKrxhdAh+zarmfbPRAyJ
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c52624d20a6mr728675966b.42.1796671322147;
         Mon, 07 Dec 2026 11:22:02 -0800 (PST)
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
  a640c23a62f3a-c52624d20a6mr728675066b.42.1796671321855; Mon, 07 Dec 2026
  11:22:01 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130193139.1401044-1-ehagberg@janestreet.com> <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
In-Reply-To: <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Mon, 7 Dec 2026 14:21:50 -0500
X-Gm-Features: Aa3M54o42sBIIQy7LiFJVS7gaL-u_qKl2jECDciqXuEDzDSjyXvWFVyReymu51Q
Message-ID: <CAAH4uRDndufn49akadOF7Mx_NyOUM5N_WFMTnW+s6St-Oe0WDQ@mail.gmail.com>
Subject: Re: [REGRESSION] md/raid10: far-layout member left with stale data
  after bitmap re-add (6.11+, 6.12.y, 6.18.y)
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 	Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, stable@vger.kernel.org, 
 	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:35=E2=80=AFAM Thorsten Leemhuis
<regressions@leemhuis.info> wrote:
> Usually the stable team prefers to stay close to mainline, so they
> likely prefer "backporting 7435b73f05fb together with the patches it
> depends on". But note the "usually" and "likely": if that would mean
> huge changes then the other option will likely be preferred.

Thanks, Thorsten.

That is what we plan. While testing the backport we found that
7435b73f05fb alone makes interrupted recovery worse on 6.12.y and
6.18.y, and that mainline has related bugs. We posted three mainline
fixes, written by Jason Chu, on Friday:

https://lore.kernel.org/linux-raid/20261204174621.3475573-1-ehagberg@janest=
reet.com/

Once they are merged we will send 6.12.y and 6.18.y backports of
7435b73f05fb together with them. Both are tested on bare metal.

Thanks,
-Eric
