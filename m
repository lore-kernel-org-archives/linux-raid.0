Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962401;
	b=ao0/DvryAFyYmtvdgy0FPvw8L9+XLoUGWqhXRs/VQa66dXxt5PLxE1nFAxft2jZaOmxN
	 TqvymdYlFpjjt9k4353fhh1RnT1ugkkv3OD05I2Ad1EsnBcmHV9Z5IK8YyTLHH1kWs2qM
	 PEHT1S5/TAVpnDNfXmEB6bDiBl69GKcHDGLlmTix+wJAs/6Vj3c30aiJ4ratgWk14Hbfy
	 4527SdXe9bsEdf8aEtTYlpMfJiecSU2f/LqHlqCv9eDRMCcMpLawZcLCv8b+yoClkFvqY
	 e4+b32UWdWvuBpnlKEuXkcqkfwsEwZw0OWRu5HRya6zkh/Mzau0ImRiYdNNKycWabEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gEoFq4kGHHz/EPd95MNowJRPfVX1Q0jZdr5UK2FTGw0=;
	b=0lVGmrKhwTlhpJkzxkCC95SV5CaOsYayI44/WzPdOshiu+KmXz5mb99/RKJ3ilebdWf7
	 eP3LHmEbO9BDFi+ZNUS+HiL3v9Ptvzd97hlx7/feBix+42XS4RVsWqafH7FiHisdidc0z
	 b3QYfnJxHuAUGtGb4D/DYdPPHRH4ijpCBkEJL0Fnm5njstMLQF6kFZOCeHTDbrgPDrSg4
	 piBsh8dSp+9FhUV2NSzHXd7+jA7OvYGFeoWbVwBOGvYVjIa54NBoi07T6buL2VNKL+5HQ
	 nMtCxUqs+W4tW9DqgoUGEiFPfGEFtVS4Sjr/rVExTAfe7BkQcr41hGHEpS1B+6K59mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQuwJ6ho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1112A606A334;
	Tue, 22 Dec 2026 18:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQuwJ6ho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E851F000DC;
	Tue, 22 Dec 2026 17:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962400;
	bh=gEoFq4kGHHz/EPd95MNowJRPfVX1Q0jZdr5UK2FTGw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EQuwJ6ho6CY6s0llHndqJy2h+NJtZ2zREbV4gA/QY8BCWvWbYYw0gqvZ+/hE/z+zt
	 BtErdYNOYZCw/GAtiBXaC7iy8Ti+PyUbMeYbgazFz8fR0efIMws7q1t/1wGIosaLed
	 Yn0DOoTssnED2PSFQaCjgKTrp9RqPZUR3v7OqmXqP0xYw4R9zmpgsFwZ62R/hoeWhK
	 k4iXK1n5AKmKivA5MqR3ScgYaRXzpM4Sf5veKr4eOZXCsKjTaguwF6XfAgH8EA9++d
	 lurroP9AhRE3xaYM0FrI2MXUc/XLKJfTk5s2pX8F9jZFKGjMDyJqSBd0KTBjjDqc9f
	 Q/FzYIznSMxFg==
From: Sasha Levin <sashal@kernel.org>
To: Yang Luohan <ylh440104@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-raid@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Markus Elfring <Markus.Elfring@web.de>
Subject: Re: [PATCH v4 0/4] md/raid0: backport device count and allocation fixes to 6.18.y and 6.12.y
Date: Tue, 22 Dec 2026 12:59:45 -0500
Message-ID: <2026-12-22-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220-raid0-cover-v4@ylh440104.gmail.com>
References: <20261220-raid0-cover-v4@ylh440104.gmail.com>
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

On Sun, Dec 20, 2026 at 09:04:31AM +0000, Yang Luohan wrote:
> Changes in v4:
>  - 2/4 and 4/4: keep the upstream order, i.e. leave "err = -ENOMEM;" before
>    the device count check, as upstream cf5963d6781d has it
>  - 1/4 and 3/4: add my Signed-off-by as these are adapted backports
>    (kvcalloc() vs upstream's kvzalloc_objs())

Queued for 6.18 and 6.12, thanks.

v4 lost the in-body From: lines that v3 had, so I put them back: Gregory
Price stays the author of 1/4 and 3/4, and Chandradhar Kumar of 2/4 and
4/4, as upstream.

-- 
Thanks,
Sasha
