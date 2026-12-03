Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315761;
	b=uYevnr1jedlO/DL07rCVwYFahuo/DpAE6k4pU5SMA3UcQ9D/5Hk1CbVh8jUwQEP0AEe7
	 rfC55tpKPKHf6aitLsG3lOnCPXQ2kUe6HcU6YS0s+U7YTi1SV57KwaCHDKNf4JvS8D4Q0
	 enoVk56HGPux0fdtmwQMsRE6KSl45RS+R/iNL0mpspn4qV43tiuXUTHx5N+4e0zqB5egr
	 bhnHPkoboxxrfIfWe2LYrvk1yVjinOs29YVmINtdIqnOrgTWYs3TI64FoTNGYfDW0HbV1
	 SroGje+weIy6PEislRdhekMep/poQrCfK04CTHh8UFHTcW5nu0QBUm6LKmG9LXBIioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=COlQ2QdJBcG3JkY5whcLamZq5JVCnd+DBDcMdl/odsA=;
	b=lnvQaAQulAhhHR20XWdhxeFLDqM/hNF8rIy90Uh0WJjcwIlQY9ByduBQ39xEzO0zi59P
	 PrXXVdFFo+2CImQ/ggNwTITPMKeHrqZ1gI7n5jv7catRec0CUdG3AAaVIL1ESuYyh9mFs
	 A9DxGJCzAFYYC8npT7OzCYPKR/8UAFzAoaeU1mO4rGVxszCgSrofQnNU9FNP991BJzSYk
	 +kOtF3JKJzsW6P1aY4DmzYEaloksia/twI/oda2TF8QJuzxPAVh99nVp05III5kwAGPxZ
	 Ewu+nTAkTfu5Cwqf0Za7cL9dBCrR4Tkh7+Sgjalb7eHr6Sfm/qCMSHEl09qVK7F3BYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlyDgWCT;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A98606A322
	for <linux-raid@vger.kernel.org>; Thu,  3 Dec 2026 16:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlyDgWCT
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso12774019eec.0
        for <linux-raid@vger.kernel.org>; Thu, 03 Dec 2026 08:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315761; x=1796920561; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=COlQ2QdJBcG3JkY5whcLamZq5JVCnd+DBDcMdl/odsA=;
        b=FlyDgWCTpAODf+8IGfMzAb5kkdG8m2vBK54ByWHw/pw1pzDefVfxbRuVcWw/cUKvz0
         uHMcEQcTxoZJ9/lUKPvpm96Qpw22bCKTJYFzrq4lc7onMGK6FcInV2R+X2tc945lgpY/
         31PV8CZU/qXLObF5sm3Uvmi98185gipTR2eQAGVlz3hxlBn08aKSkX5LN2k8uOmpIqGq
         gWQm3KC8A01HKzkrrkqUJ9qGYSDzXA6r7AXdJnlTwqvbyPK5BxOHYs5MwaM6XRuyPmGp
         yRPSz8om+W1Bo8+P2csR6vepDafO1d8ITN9pkfsHzuItuk2MoY4pzjn0bivaO8+/d3NT
         sizw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315761; x=1796920561;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COlQ2QdJBcG3JkY5whcLamZq5JVCnd+DBDcMdl/odsA=;
        b=GaUrd10w0xrFTosnPjehCutuQ0boow7GUlZSfgyguXf0nVCcDZyBiUdUTzjwhq0wyi
         O2egnfW11OQa0IwYF8qPJE1yL3mS5VWL3j+dHagP1VHSb/YvHqTYZVZLitPKjeDwDnlj
         Ngf6B5BgIpmLrDSANGq8lOZrxec0xBbiJ2YtPa1SyXJRsXzOJlmX+GvZ5e/3LfsCiQkg
         MYbbLEslmVy2ErxSOXIibwRDMm23IjGPh0i9rLTNMbtsCoHaICFqDXLSfMApeiDnkuff
         isRY025c3eUQK7DGMl04kCIdcIiqQu+n+RwOUQSFX82fnmSWHD3TSUwwEOAcb0o7Mewq
         8g4w==
X-Forwarded-Encrypted: i=1; AL+hErEvpV3h+SUwtibi6IwpEHWhTiA+vS/uJBIDvfJEyaR2SjM2fcSd0IalmVKvWGpUMGAmexdT/QRJOgCf@vger.kernel.org
X-Gm-Message-State: APuU4Z/gMhIKLcWcjHnsri/KAqsyU/QrISq+7ILPvvfKOslUTsvp+zaO
	Jlytov520+1b1cihjZnCbUYk44Mwt44P6bTiEYMDUtJga0fzhCqnUnXX
X-Gm-Gg: AZFdTZd4v4IGc+8y7aPGdyZBIzIIAPGQn6wD7C2N8aU4rmReRt2hoYt75RZ+G833lve
	RpolbcRU5O0zQMObVW8levKIzZcQ0rJuT7K7b8hjkOr1TXGReQDdbgD5PVJ9BRG+YgMV7mD2EFB
	zo3L4sZ4MKJLhPJBVIzO6/ydrSGo+C6cuKHOG00gmhgWyafaM68PNE+2XracuKSTQ7rZOliD9/1
	4kStrcjcu1gNIYMGKy/sNNsTmvghu6PwVeE5FXvSMkOeGe3Jz6F5vx4IAqugb9pRM+mHf2EvDPf
	5iBJDTzQY696RRar51gnaYXtKZOqHvBnEsaQ7YdtZoWUzgDsSmdy2+pnaNF6k6a6fF8UCsXjGXP
	DaMz0FhSgSSHnkcMyWNo7dKH+NjwgWBdc0MXP+ccUY+7LyaJjHuRzT6tHpQNRiTa6PTxor7AATl
	qNMTOzliuTe1fW81rPXZZp2BOb/vAVoDHisQ6Og8hNTsO4tyeVtBY/MBhwDrAubcyqVYlrhewgA
	5GqwlXTOR8AaYRfiEBfv1eNPKE1sw+OAiFfbRrbdKewZoClAngstfL42t3BTA/hvCOsts8=
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr32923320eec.35.1796315760233;
        Thu, 03 Dec 2026 08:36:00 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm129923650eec.28.2026.12.03.08.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:35:59 -0800 (PST)
Date: Thu, 03 Dec 2026 08:35:59 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 NeilBrown <neil@brown.name>, linux-raid@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [BUG] md: md_error() dereferences a NULL mddev->pers when
 SET_DISK_FAULTY races with STOP_ARRAY
In-Reply-To: <179485814811.2717200.2781687925159937094@gmail.com>
References: <179485814811.2717200.2781687925159937094@gmail.com>
Message-ID: <179607220165.564818.9943258872613147725@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Song, Kuai,

Gentle ping on this report. md_error() and the SET_DISK_FAULTY/STOP_ARRAY paths are unchanged in v7.4-rc5,
so the NULL mddev->pers dereference is still there. I am happy to test a fix or to send
more details if that helps.

Thanks,
Kyuwon
