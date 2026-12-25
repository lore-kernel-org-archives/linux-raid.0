Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235528;
	b=IMIc9yyRxCeAias9Lb5SHLVYQUzBKo6oVIJkQ3eqWg4uD5Yw/kOLO+CjnRzh0IFPx+lT
	 7h3zs3sSTMTs8V7HGxDzqlJR+oshIL1KiNmxVR4E8svpuSwkWxuLUnpOU+0mqQs7jHo6T
	 6kyOkMm758NdKOwPkXf4od9JL4OQBX1YlHtTsSw5Lz0lti9IrbAU8CTaoDCBrARiy7yZ+
	 PSu0BxCOajksolHhePKYtmVEF3sXyNshnun9kztbdp02WCaijijejhhZu7d8XV+xmyvn7
	 /DRTJe49jnKERByuXYOGOO/DW/NCSnJhz8UiF/UEsDMj8rXkmXnRSWNcLCwVJLqoXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZuMlmc1CI2TvI0GVGSMuuzLAIa7Mcg5degtRZkhIqa0=;
	b=dgH0Gm9vU3o5jJgPyOT7YN4wuiXoM0NoVWopvzuXTlVncIZD6dJB0XF4EB7NufXHWXJ6
	 +b3HhWhLEZp2sRtnCwiB2BTQY0HgCw5fRJMeqQwXQngX4vkx4Ldiuesd7nDtlukeW3saf
	 FFRTTW2Q2Es3e2mQp8LwvxKeHgAWgULkVco0kKGeekbpwaxsauEvm+LsHPuIDnsanbJuq
	 6F0SmaxLvaco7Jz9Ojg2olShHlViI/NvcJAlJErhm8w7hWRr/YG9rAtlnIUr8dPQmfWPr
	 uMKwwTRttKc7Apr+YWDPRrwoj0OOy25okiOCWwX2OmPr56Mr3ealw/lfwe1QVtXAJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwIu+NxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0C1606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 21:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwIu+NxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6369E1F000D9;
	Fri, 25 Dec 2026 21:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798235527;
	bh=ZuMlmc1CI2TvI0GVGSMuuzLAIa7Mcg5degtRZkhIqa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwIu+NxL7nVMpzHmpc6TkXIPJK5hOk9GEGlweh/FejwCTL5PeB/NSBDbiYTnXYNTj
	 7tQ47MMGT5p9FbekgA/craLitpgtLIwckG6c0E+4WXbMOb5qxt3KA2Si1vvw1tpNLY
	 4XRb9iSWVJ2ccafhKghShFhReCD4sxUanBgTWrpEQVo8lJtBkIVCvqOy/90KpIrflq
	 BK05vJdk0/jDMgqezhsmz84cNzX7evAjG4+E4qqLKQsCcakmAyWnIa7VlSdOuzWnTy
	 /nG74RbHPN4gQoVp/JhD3Kq7wiTy5wVLG/If+VnhEdCTSSgTlE+gK7UY0AlX98Z6XE
	 F0Wla3eFjcL+Q==
Message-ID: <sashiko-outbox-288473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md: don't take a member as in sync when its own
 superblock says spare
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261226-md-spare-in-sync-1-v2@snowrabbit.org>
References: <20261224-md-spare-in-sync-1@snowrabbit.org>
 <20261226-md-spare-in-sync-1-v2@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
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
Date: Fri, 25 Dec 2026 21:52:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md: commit message contradicts super_1_validate() forcing
  MD_DISK_ROLE_SPARE
--

commit 6ce91ef4d1488421baf04fe54cccf290242ab68c
Author: Showta Ishizaki <zakinko@snowrabbit.org>

md: don't take a member as in sync when its own superblock says spare

This commit changes super_1_validate() so that when a device's event
counter is behind the freshest superblock and its own superblock has no
slot, its role is set to MD_DISK_ROLE_SPARE instead of taking an active
slot from the freshest superblock.

> Before the freshest superblock was consulted, the device kept its own
> role and was recovered from the start. Do that again when its own
> superblock has no slot.

[Severity: Low]
Is this paragraph accurate about keeping the device's own role?

In super_1_validate(), any own role >=3D MD_DISK_ROLE_MAX is overwritten
with MD_DISK_ROLE_SPARE, turning faulty and journal roles into spare
instead of keeping them as before dc1cc22ed58f ("md: Whenassemble the
array, consult the superblock of the freshest device").

The note explaining why faulty and journal roles are treated as spare
currently sits below the --- line and will be dropped when the patch is
applied.  Moving that explanation into the commit message would keep the
permanent history aligned with the code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-md-spare-i=
n-sync-1-v2@snowrabbit.org?part=3D1
