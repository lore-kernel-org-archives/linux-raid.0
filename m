Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772398;
	b=wI9lBtc6Tf85VonoDIzBes6sQEdy9IrIZuJjkffVOVF8XlC8OymanDoJXQ7r+stGkwpW
	 jZjuZk6kt/aut7BLU/awg5t7s0dkobmDuvJn6R4HtyhIIlv0E2dvnH/PqYmd2y0Vhm7o3
	 8SmUAKhhtPn/H8wp4FcZ9TKEG6Occks+qs4LUgZJo58Gxrsd5nEOBCyrixL9qWuHs6p6+
	 8lluDPM1hnmzuAe90xChle6A89C1Qws8OGp+AmQ7ZfJeVcGPNZimb/BC7Evom8Dl1VxZb
	 EZxjwkXGkFmttYuE7BdOKGrONOP/YyFZTyUftT+MmTLdf9gdZe3BzmFI0g7OOk+FmOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZU1CYaNI1wF+NDP9YysZI1hmkTrNOmLsG6NBQUSJ1rU=;
	b=IKYRzvDAjlboSnYPOObOeaWFLUfXFoobGF8oi4W22DMExyzN6r6Gq7NseSjtLd1HYR+s
	 IjIuIOXFIaLnBtVip6RBnNpibB+35ad8ABXscby+rv4Cx2A/OGT/uRALECu/J3pkimRo7
	 u09KYMIN4twX4JfgpOMuJbArLfr+6GAmjAjcgnmQk6mTSyHYwJtP3FbKFIuRo/42In72t
	 pkubANztZaD6eGBVT2twiTQGhX9eZcUlTByPQGZoXh2Vj7Pw6SWAq7dFO6Decrgt4F64i
	 IuSV/RPKPfOrmKpkgwSQPrSutp7i1ejyE42dhrBnUgRtCEbOKJGNmp6cn2lv5wYDn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=WJpqtUkE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F01606A31A
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 13:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=WJpqtUkE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so1685085e9.1
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 05:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797772396; x=1798377196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZU1CYaNI1wF+NDP9YysZI1hmkTrNOmLsG6NBQUSJ1rU=;
        b=WJpqtUkEEIdO6aeN6L6Xp7maWdGNVy5Ms2vj3FVGzz2ykwD+zPl/1NtbbyCOuBRF7v
         LSdeCgbTNVsWeT9u5626bJEc49e+pJsd264AKdPuqEy34QWz5ndBSES0r+pNZuE1qQBw
         mk19efHnZwtYGNrK5PDMsGvbhTmnPD/c0P9ihTqkedkdc9sOTWYgiQaphDNssJvt6qfI
         85JeSQu4sIiqu08l6tQkntDSK/5KEWnNCcYHHLTK08Lr9LmOD0yKngc4WoPzizHASTX1
         +eDZH3F5ZBt/ZAWvQmTc3F+CrJyMX6u3ZQmRAACzKa5P5UECxNJvdUN5jTtBfelbRDma
         GMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772396; x=1798377196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZU1CYaNI1wF+NDP9YysZI1hmkTrNOmLsG6NBQUSJ1rU=;
        b=cKGF0Ywg5a5tDaYeMZnbnt/teTs/2F3SsaTFDXrXILpHQ4fldDgqy3yQsCR6TeBasP
         CI3+alGqIvdL4Np9//9Yx1n06O7rsgCMt3MBGbybm2VD5HGyAEeMNxK2AogFyZ9TOEgv
         QBW8+ERjAtAZtbjRm9+Z/rOdQeiudj7tt6EOoK8Nfwkz3GsciHMhxldJEAS9vbQVeME8
         gWNTj1BD7eWyvw7o60AgaBcTbKSsJEZXYi11XFkNv+98/cgMoO3hY5w1lPlmsB2eWadX
         P/v1DJJ6yo6f2FL8+oCjYIs3DYz/LMxRS+PoGfu5KkO3PCDavPMd7QS/xv6ORoAtA/RJ
         Yd4A==
X-Forwarded-Encrypted: i=1; AL+hErFdRI8ZadJn/168TZV7klKVjMos3L5+O5M76MYqkBk4TYSb0PNTG9RAckAyzH5wIx5aiqu0eXO5SBR6@vger.kernel.org
X-Gm-Message-State: AB4q+uHD0cil9mAyCn8yqZSKsdl1TuutAUjQVfARiFKFAyf23PuR0BVU
	lsyafZC5LK+u1gO6FiVggzGAETxcJYXnzlQrLLP3eNxGcNKlwqhTLCjYZDNq2ZCD6CyHw+SPv3j
	gJUQ=
X-Gm-Gg: AZFdTZci9uJvvfEejcPMTRNRkDZoZ7Ul/0VbN3CBSl6+84Tahqkh0Lp2Iau0xC+Umcs
	1+5GW857F26UThHuj4jVn2BE3UMj0m1aFHYbaF6l9WKycttD2i1XyFZN1YO4YKLWJWc8H6tKewU
	p5u284dkbzhVLi5KkMGcKVF07XtXcd7vdJKGP03dUn92FOjkuk3RlFv9ySxvYmoRHmgAUu30ghH
	9F2WNRS+5XadLPQghsmBRJhHtwFTguCOkK4Yt0SOtrccFbK/njB6kaVt/RNAddvNuFZeQ41BcxA
	IT4q8BT+NRJaKV5BS1vhuBZxOLJEgkki+L8wT68OcPTpvUqZ17xAsEh7TSza1Qms8P3+aJjXBdV
	7wi7frcotpHJKbRC8LFD5hV6ji+I7CpRRaO3cJKuqJ5ykg9KD5KJMk8Yd1wTL62CwNnUBQpWw+O
	kSmfHoLus4QgaZVjayMd48vBk0vR3LHlid0O3IlshqHmjmNKp5j8MZlIKELING2ek82Xlq4CKtk
	k8E82IHsTwCoXWg+JhSkSOK9iZwS/a0D1/jWYVfF0rEiTqkO3H0FZLt1mauhRxTCv4uEBGMU2CP
	wR8iCYrDJSAPQkXPeTcmB88ZZRxzV9V6OqA4R52aybXlAxHJoGWtECOLjcDa
X-Received: by 2002:a05:600c:4692:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdb2540394mr78523015e9.5.1797772396073;
        Sun, 20 Dec 2026 05:13:16 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm95598805e9.7.2026.12.20.05.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:13:15 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: yu kuai <yukuai@fygo.io>
Cc: Song Liu <song@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Corey Hickey <bugfood-c@fatooh.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded array
Date: Sun, 20 Dec 2026 14:13:08 +0100
Message-ID: <20261220131308.296969-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e2d949fc-6f3b-44cb-8012-8dc1aeec0ffb@fygo.io>
References: <e2d949fc-6f3b-44cb-8012-8dc1aeec0ffb@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kuai,

On Thu, 17 Dec 2026 12:50:37 +0800, yu kuai wrote:
> Sashiko findings looks correct, bits can remain NEEDED even after the
> array becomes healthy.

Yes, you are right. v1 kept all bits of a new bitmap, although no device
needs them. v2 drops them, as the current code does:
https://lore.kernel.org/linux-raid/20261220100000.612907-1-mykola@meshstor.io/

On raid10, some of the bits that v2 keeps for the missing devices can
still remain NEEDED on the healthy array: re-adding a device clears only
the bits of that device, and none while another device is missing. The
current code leaves bits in the same way after writes to a degraded
raid10.

Thanks,
Mykola
