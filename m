Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243378;
	b=sQ6yoqx9aEAFYHhfSCzoOBO7ZQZrqcP4C7fqxp/T0O4bxegGyo01Ua+Cl/sbg2zEw/VF
	 UJ7C5Wpp0s7Pt7PIkagLpyaGGxalrn6oCA5zwLcPwdpQHmvNDocqn5WrfcpzoZUUScoVw
	 57HraCE2rBFPiRd8foviBSaM/B+A/i9O4w0G3sMnLDpLLYNfXp2VoGNl1HAgiIY4+W1lT
	 gUqbxOSO8a2MWJ59qvcqHHrUvf24FIGRFeGt5YfI/LSyTcW5jpXi36D7JMDlnoD5ecoWH
	 sy1JoB257CX2Qg7xujz2RWf2l/RJJDJLw2byTtBQjXfTWoSa4vbX5uOFKsaKCxOuaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
	b=yOO1qzD6f00FnviZkYFkRRVKj6RMeATLbFYhd6NfW2Y8MgOnaNX0D8eG5CTDr0kqWw/t
	 XVeuTof4L2QaBAPQk02mVKIejRCEKGwVNuw5+cgRUw2dzmxAI0PMVKHfAAbNi4GvPGUoS
	 JARV7GMLKILOrLTh7eXSvNtSpEeWfHNzGrurM+SQ+MclURv0l5QUqQFqn+vNIIyzNUk1N
	 88K1OHo4L+7fML5S6rTU999IzlRHaSAtzlzRzsl0y/zlDtzreQds0n3VWoNoMDfUxPiXH
	 ITM4Mbf4G3GExBgH1/G2xWzzGQyICSS7uHM/nkKFT1rrAhNl1NwKNcexMQfTDZwT0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyr2mPI7;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BA8606A32D
	for <linux-raid@vger.kernel.org>; Wed,  2 Dec 2026 20:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyr2mPI7
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so15677243a12.3
        for <linux-raid@vger.kernel.org>; Wed, 02 Dec 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243376; x=1796848176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=hyr2mPI7xy9kwa58SUcUY5kDLtpnFtERoxEbRyzCvRo4Db+W2GU7l/XkracDmqZ48e
         UHpfvt1impG1XlABnRsIvDZ1ddGboMcMdzrYTaP/0evsx23n3FtdlpjTZpQ81HYeMuws
         H5gYDp1m6qSR+psjnNpNJyT3ttxtkIwf2ITQBXV7JF4h4vZ395LAmNwEjfAhqu3joTe9
         oAfcAzApxosgjrMkYxCjo8k3WfFTKsw/CWmPx9ZDmJRSoeji4QD6ualT9JdsxfIBn5py
         vde69RuNt5DDMp8zG+QrQg8us8PHFIRYj8XVPNFeeKUWKmfA+qT280T9jrFhpmYC3/zc
         mm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243376; x=1796848176;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=rVtZqrGlPITkB328D8ehv16eQ8j9OYy1O1UL2oouGeAJmT/Qi7izUQpZuGrpXYyCpM
         HZzKGtm1DFhiiNOeJZpxqEx6dVKhiwOoSzv2U7oz6UJK3JgXXN70Tp0Ud/nTiaW57Ti9
         EjnBSViNwTRNeErNuSwlYVqZNua5Pa2LFc/0up5eJyBlFRY1kzAFgI4qZJD+gZ9mxlOd
         n0BDYSB49Z0BJiayLQqXn7mSL9kwpSUUZgIhGR4BhRnG9NS3fP3q+v7BKYr7fTywIZYo
         UF9Sxtm0nWI5SaCSPXoSlUYCzaOaGQHeJp7lx2htLj2KzGQSjBErUa1I9aB62J9kPwHW
         DCTA==
X-Forwarded-Encrypted: i=1; AL+hErGtqvUgQjxa3YuCzerAuZq8oIFKvxuzUs1x2ps+W9+sYf16RtLwhvE5y4BGp2N+SvVchSz/Pn4wrIuo@vger.kernel.org
X-Gm-Message-State: APuU4Z/OMEKogG13hUe4HSwvZi3jxgNPKirGXYrkLaREg2GtoTEpYuHn
	CWOcO3C8TuNsf6Blwl2zQLNjBh0M2h6WJ+Bz6u2N8ygZaJ/NM5fwuFjo26L52Q==
X-Gm-Gg: AZFdTZepBJG+Dee9bgz3GqTY8XV/VOjcczTqRKj0PyqiPqaef4oZQG83UEYXAN7ToLv
	InSDSsLxfiZPm+1bhSWl8lzizCEE0Q3j3bqHCmMH0K5q8cKmHUc9Im/tNJv3QsPXwMM0PTiKX3O
	uAcwyzOQJ9W4N0lUAXWNWAzqNRRwB+pT8K42XGmAvSXhNpIv5mfpb2p3BqOQhDh33/5EosT6AMC
	ZbosGsQiFT1BZ8MBD03VFCh5fY9lFU8vLikdV0CO1dk8WiCZMzvTmICpEUFuZOY0PczU01+JSSF
	/Ed/IS6jIAOhivBND5CqSwbvMZl/NDDD+wTzYzZAoC0wjzEmVajs18hLhR/AVq7wQFoftNXaQ0j
	EOiWClFyS6bEDZdYlxsC0CCElYmeRkfOQdZAskugg/bGsvZtxQ1ryeuM6UKlrny9uQ3RzbxHU/X
	8w1rmbPL09x1Xk/SpB4ESivFg1apJ1Y/HhREl5RR5/Ea1CNl8dgLCuXtpSFMKVKP+FxL4vPPbLW
	xYXPJqv6Uac5v61OcJDT+Cf8VkDsts7hO+SfxMoBZMU1q9qHx/bUrHC4hfXevl252KPMq3A5lGd
	SObw0fnsUnbUK7ObGFi3y1z+xdTvVbFw/XGPSTg4Cv8hENs=
X-Received: by 2002:aa7:da51:0:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6ba37ee193dmr23011065a12.45.1796243376569;
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
Received: from localhost.localdomain (luna.k.pl. [193.239.59.185])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm17092163a12.5.2026.12.02.12.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dlemoal@kernel.org
Cc: dm-devel@lists.linux.dev,
	agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	shinichiro.kawasaki@wdc.com,
	hare@suse.de,
	hare@kernel.org,
	song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	john.garry@linux.dev,
	abd.masalkhi@gmail.com,
	linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/1] dm-table: dm-zoned refuses md RAID1/RAID0 as its regular device
Date: Wed,  2 Dec 2026 21:29:34 +0100
Message-ID: <20261202202934.665284-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
References: <20261201121037.366367-1-illofspeed@gmail.com> <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/2/26 07:49, Damien Le Moal wrote:
> Strictly speaking, the zone size is *also* an I/O boundary. BIOs are always
> split to not go over a zone boundary.

Thanks, you're right. I reworded it in v2 (sent in this thread): the
point is that the gcd() of a zone size and a regular device's I/O
boundary need not be a zone size.

Thanks,
Kyrylo
