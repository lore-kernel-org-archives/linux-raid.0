Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466980;
	b=nmD3EAMW/y9FITNpaNKaAGooZnuwaZ3d/zfCdwMHmzKwnBubE7Y91ohIEFjYVtC/P2Lm
	 3UH1ytEPslcVunxlZFuLl0Cxy1oFJfKy1ZUniFNy9I25nGBs74at+fX2rPMtgKcJxp1vr
	 jhJ70aOLFCsM44mNZZi947NDY7OMnSE4JXlfFLnNPt26K0KMbK/Vtt+18HvWcKbraScx9
	 cZaP8pv3s7grcLqDlVW5eF87hd9pdX4FcN/6XHrpqvOmmK64K6jtigCYi6l/NguW71tPB
	 D8E9hF7IcVoKhIjTwZGSNX7aOqL7BUtc8AefdNbXifEdA9UHI6q66aChDWZn9aDz01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466980;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=z52rKOiZLWtqmR45yeuuDC4CXwMIj+9ApbnxjfaHhLk=;
	b=NjxEVGGcEdSnLRFKb5o7lPXNqolOamnA2HDBTYzMDyew8xEW+toHnEtH+RbAZzUikU7z
	 7wRFqWaEIOwD2tL5XFcGdax8OKlDe/zzJPCZdZOJhsmVQ2b//UxNIYPG7ZZZgKPv4BJbo
	 Hjg5FSeiiMm3+fX0XjJGaMX5+ljZ9Lo3+H9ccRXu+k9nlhugeFJed9hHUxht7UXNmw6q7
	 IHHNs53mAPyMY6tHxw1lqGO/klRmY1IGX1dK6IUMN7i4iusyvTuyDJICKSAwChVeb4mnv
	 CP/WSmrujSCv4ZKQobXqGLFgeAuJ4qa2I2HGCEsv3nV09eKtui0pgiAHYdpQdkbo1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=GsUj9pvG;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCFF606A683;
	Mon, 28 Dec 2026 14:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCFF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=GsUj9pvG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798466976; x=1798726176;
	bh=z52rKOiZLWtqmR45yeuuDC4CXwMIj+9ApbnxjfaHhLk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GsUj9pvGyXa4Th0OFjjkWx8DBb6bopV8/vZx3FL6Zh9Akyo3NuNEba4q3cL1UXjrZ
	 ZcY6PCqirZpgLGE+XPTSbWClw4KA13JDX9oxStTKahGG2MKJXwEsZUx6jiwxxDYbqs
	 k8ajHMZDqIXdbhKXDDzEy2s3ztoZ5TU54tinkMri0dv1bpWALYL3SSdhdWDdEq7MbA
	 c8DDx+dcSvLxDLv7lUh5s9mBfBBVjEw0sUw6OzMF+kWOEHcSD6XzR0Bee9j/zhyLKa
	 uSsibPOUC/aIsErBNTuHm19BXOY8ahROQUXDIjNu0ZVfmdfA88nRYUo58OPLplBJLg
	 inBzA5/LDOGUw==
Date: Mon, 28 Dec 2026 14:09:31 +0000
To: Showta Ishizaki <zakinko@snowrabbit.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md: check for a reshape before a resync
Message-ID: <07rmViCHmAqjg1FMW8sz7Tg0OQZLIbKhTW7I0m29eD1Z78PLsDXDbACbgCYeCLLLxhY5WIBPOUlTLSZrDLSSDG3R32xGJxHNghnk_rW-370=@raidlab.org>
In-Reply-To: <20261228-md-reshape-check-reply@snowrabbit.org>
References: <20261228041134.2734962-1-mc@raidlab.org> <20261228-md-reshape-check-reply@snowrabbit.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 3227066c24c3cb085d572e8da359f7c55631add7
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

Hi Showta,

thank you for testing it. I also tested some of your recent md patches
and will reply in their threads.

Thanks,
Miroslav
