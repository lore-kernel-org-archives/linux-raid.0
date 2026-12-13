Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182045;
	b=q77NwYlBx3l8a/5ZziDhGN2obQjNwNt4HCKZH5f5IPwHT1zBHajrqemM/4o9Ihqr37I6
	 nDubz2aaNSAzUoLsmA5zNCb3n6t7Xhtzc02oXqgx4YjeEjQ7te/CXpMvI4LAx+QeURUBL
	 pZ+jqms5KThTEvFk6ft+76IElawS4Vi3AtNlG/pKZBRpTQdJ8OuNPSyVN2k2k6E0PQx5O
	 RxNJsEoUmDk45sC6Z04lzGei8jck9c2zOH5wreU9V29vV8naTfrWTgfZilcCPotfga6Qj
	 u/BdmuxjTFmQZruk7vfbB7ZQ8EeGpChV39vokQfxi36kaBMHye5FM2W7ckNE4ds7AjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182045;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jN5qXp/e6gOP3+dU6YGHoEHDCDFeTaN+DAs8WIqA6+w=;
	b=e2PThCVM/mAnBU+K/hOORcV2KXlmxJ8foz9fOHXTEZeJ6PFIHEFFBZeUpF0T5FCz+dEv
	 VcruHdoicT71tKIb/S37zRkXRg6LLehDDr8+G2XSdAL994fLb5rjtdt40RuG+T4RbUQIv
	 xhsEZrkCu/rSs5bdyVf0ARPmlOfwz/oG5UfhJ43ZG0GDHrflF9mCii/Quw+cdwlhFSd7E
	 qFwiQYsE9Y3kb3lGS4KqZIBm+AwH87E9lidki5ufOY828M18ranCc+8jw0opJ+Cl9mvoG
	 n6lrucYQahc/sseKpq4WJV6iDOU3kmVwAGvD8esnfQenaQpnHy3xQYd3QQFXtiATUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=0qj3ta6p;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A94606A331
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 17:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A94606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=0qj3ta6p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797182039; x=1797441239;
	bh=jN5qXp/e6gOP3+dU6YGHoEHDCDFeTaN+DAs8WIqA6+w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=0qj3ta6pgrlzgwacWj3AThLO9bebNMJtqB30MR8M6EzBzz4E3S44KVdFAdqC1jehT
	 ouBpNzT8ng7gVSrGs4jwtBmr17ETzoM2eBAyZNSp6j+64f9VPh7gBcjmu0jQu8tDn+
	 2w63MqsYwNH5pt6C6nVSTiSE+y3Hpq5QftvWlOyBRQITXL06/I+h7oT69m62UXnCgO
	 3VLxegV1i5jg8zkM2aFeMwivL4KLHVylkUZRTHwws3YqYODcZ4N0ryJ7sL13/jWDwR
	 IBOf39Bx1sK+lrlT2iGSTid/zDICq8AtbY0vdhQVt56R5ndTw7gDsMqhrGhJj8eOoL
	 2Z57fC6Oi1o0g==
Date: Sun, 13 Dec 2026 17:13:53 +0000
To: yukuai@fygo.io
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>, Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/raid10: don't take a recovering member as the resync source
Message-ID: <x3WtJj-DnX3fPB22XXGk9nvhfmkHabUUK9Xz-_FUyZdUxRuR_X87nzJlSaV4uF-ZbQSD9EZzm9CRVhM7G5Ddu_fUueZfiFBWr6lHNXKVgf8=@raidlab.org>
In-Reply-To: <7c43ea07-24c3-4a56-b0cc-32019db85eed@fygo.io>
References: <20261205190740.1519480-1-mc@raidlab.org> <7c43ea07-24c3-4a56-b0cc-32019db85eed@fygo.io>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: fbbb422f5582b1ebcd75bb1a36a7457805ec48b6
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Kuai,

yu kuai <yukuai@fygo.io> wrote:

> What if there are no valid copy after the new checking? Before this patch=
 sync_request_write() will
> only be called when at least one read succeed.

sync_request_write() is also called when every read fails. It then skips
the row (i =3D=3D conf->copies). A row with no valid copy is skipped the
same way.

After the resync, the member returns its old data for that row without
an error. I will send v2 next. Its 3/3 marks the row bad on the member.

Miroslav
