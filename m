Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282166;
	b=EiUuZAz7ukEwvphk8/I4ju5HkG8AzzNk20xoK41c9RBk3UH440M4E8qyUg7hPeXrRUbP
	 dWizTmNXnzHO8s0kiVVwwHFhVadPjWCx4qd6is5/FNAdcie2Y+j/QlgrW0SASr+sEwCb6
	 NuNjECEDfYNmTG6ArQBCLlvDtpsZ9rHf4NoKRaqc0Gi8dn+UDuyYEeF8ciqIryAVhdgbE
	 v4U2YxcZhr/jhMOkLZT6AYVICsPol4aD1x3JIFlQluRHOGv9JZfMhfcsxm2n8y83y4+hh
	 5F/2QZIyTJEfeFmyiFVi5JUEvNHWFWJYBqfhKHluZo1C93S5OQWQ952aVlqhd6Gq1kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282166;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dwie7zzbzkRxFo09H7TPEvgYgZj+GrWKVcmPYA7JtyE=;
	b=WscnVOqKd5s6/soskQoGplHNaO4/MlV+O8XDQAXXVlUC6Bf6qepe4GnuJowi/aNNazOd
	 IdNet9B+zkP2vUknBrXbkyAYkFpwZEn+DSpv0F0lG5EY19+ilSUjmHJb5tkiDWu2j8/+k
	 numCqDIpBIgsxxeJgJMnwAF9c/jO3NrdwV5/XvUVRvUiBmvfk9oUgXJ4CSJcHqR0K5zSf
	 ggRD4+fwvFN3gsYZ5ZvFoUoT3shcsONzsDcFpolOFCPhT5rZqJTMR31AeZdlHn5aWQ2CC
	 DufpsnmIWuDjbfydoIw8eRSievqps4QW+3tkA4F66jilmhL5JT6ZT+b9pwWwB5i9g0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=YADFMppa;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD53606A31F
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 21:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=YADFMppa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797282164;
  bh=Dwie7zzbzkRxFo09H7TPEvgYgZj+GrWKVcmPYA7JtyE=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=YADFMppaPo498k2xGaiJ257uJ+naF4B7sg8R7DlG/TvJFuraLPGlEdBSA4vewhYN4
  yhmrbDO00L2MuI1WcQX6p/XhgSzjOsFICyz+IC9e0Smh1WyuUM/55ltYNc7YZtj8Vz
  XkOgHXXdUEQ5YQrcHxCDVNVahnwv6cprsA1iHuhlxd8vE+pgwikDsahFj4CV0KInVY
  Nt2rP0AR/TqHTLMw3Ec6esRcPxwvYfV3WZM/X9vX/QxgNMTfC1IXHtCQmeBSFcrFkx
  PRZaA9/xeMjwKdowo9l3vTz7GdsY7+L6rmY+XypcJm9atsP0CGNCeM3HNPfBTzbjEI
  jeCSF6k10mPrg==
From: Eric Hagberg <ehagberg@janestreet.com>
To: ericyunlinchiang@gmail.com
Cc: ehagberg@janestreet.com,
 	jaschu@janestreet.com,
 	linux-kernel@vger.kernel.org,
 	linux-raid@vger.kernel.org,
 	magiclinan@didiglobal.com,
 	regressions@lists.linux.dev,
 	song@kernel.org,
 	xiao@kernel.org,
 	yukuai@fygo.io
Subject: Re: [PATCH RESEND 0/3] md/raid10: fix old data left by skipped and interrupted sync
Date: Mon, 14 Dec 2026 16:02:44 -0500
Message-ID: <20261214210244.3643790-1-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
References: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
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

On Wed, Dec 09, 2026, Eric Yun Lin Chiang wrote:
> You asked for a check, so here is an independent run, including ARM32.
[...]
> Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU; resync-abort not run on ARM32

Thanks for running these. We will carry the Tested-by in v2 if there is
one.

> On your first question, one data point for raid1: I added a raid1
> version of recovery-abort-far [...] It passes on base and with the
> series on both architectures, one run each.

That is useful. It suggests raid1 does not need the same abort
handling, at least in that case, so a generic version in md-bitmap.c
would mostly serve raid10.

Song, Yu: does keeping the abort handling in raid10.c work for you, or
would you prefer it in md-bitmap.c? If you are happy with the current
form, we can send v2 with the commit message fixes from the sashiko
review.

Thanks,
-Eric
