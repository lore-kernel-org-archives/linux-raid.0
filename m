Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047558;
	b=wvi6UJlUIB4Z4b8Qpuw3VPXR3a5MuOVTXZuCyghlPGId8NRAiySvxEW5XdpZl1FxKDK5
	 6sxpF9sVNL/ICeVu54gI25EnpNZwWSgeRW3ucdBh0QyzYLqAdAZLF4X9OVbgmyr8QnJsf
	 L+M2Cmb0W/XSxbhbFRgpANFL/JN1s1LxhVNGy0XGyBrOb1gH6NbSPGjVcW5xyc8spervW
	 BmYHSdzJ22DLpjQzAUrmPu5IgohPxWWSINlsw7S49OWWK60a8A/z17wToDVELzOerzbjL
	 akYX9dW2CadPtPbxysKNDb9j8vbJg7/d+sdr5H9dULdlMu7hBlw1jMD+VC2ym5THWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
	b=MrWnC70dDSJT2lX+EyFFIjmRE5+MsCOZyyk1D5n0TY9kQUatP0Dt9Aaa4y4Wn9PdDJWP
	 REIh1rt77rIuOUFvPt7N56C3Asc9FO+HldmTEVz0A/67opmd+Y0ez2cK6tF1IouE2oNyz
	 6mPGRZvj04G04NkAR6w55SrVa7IIFqL/XgG4GdADm4pfZtBp7QAN3YCo3rnjDKOJhpM0y
	 EbNz1OAva98XZhTrtopO8PSbwKMqPUuBPYB9VAz6jZpHmktGaPWCs613Uuwhu/7RmPAUZ
	 Py9b+nZJBo5p6UCOzVgm7qcBBhUADG+ca4gOUP91EOnkXJnj4FZXYtnubcJb5yLdkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZwekB1m;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24179606A68E
	for <linux-raid@vger.kernel.org>; Mon, 30 Nov 2026 14:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24179606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZwekB1m
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7596528f8f.0
        for <linux-raid@vger.kernel.org>; Mon, 30 Nov 2026 06:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047556; x=1796652356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
        b=nZwekB1mu6+nPrSahTF73DwvqFP9JV+2rwUBWRGyj5RABl9y3kn1xO7kbWCNwfHv8u
         cSbYMcQRhFifdsjqofbQVdZCrj6N3u6RRo/mLw2ZGXRcBri5lvFDpv0yNHpUqQReKUJI
         MeMKx/QnnN8MacQxB3G3fIcgIKT2uoLyIHfjeEG7E8yuZc+W5YXxsjrsSqWqPa21pTnF
         OJLArGRKbmvvujH1WYS+PJPrAEJOuF+qP6BGn8UTQ5cd8aSZPyXiD+eBVUXxP2OK9qnv
         9bKzKsjCPzD1wThqDkfiO1N7miemCzH1U3v5o/m2BU8oMBgzQwDZf2rbI82fRufoBPli
         Dajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047556; x=1796652356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
        b=UgqGvOFatfTUlIKhgwk5YcVc8JSHWGJmxPqtO6NWa7ourvcQbO3xoJO4NvV+CAzPNq
         fWVtFCbSz86ZHwSVcUaOoHt1rPHJF4QlYDPhX2fLA/YyCXJOnskbKhlP2Usmifamyrfg
         0UTZhNHRkxueB2s4YG/fZEDblO2RGsHtPyXOljttpAX63TAVUzqFuEQiMlaoFR6iWIJ/
         7zi68kD50dkvXpZFLHcaMfPGd8Jj0n297Wbp/eQXpr2hY+tXVLxGfVjoIhhfMeSm4rzB
         h8hs/SyWR0edEom8nSEhSq32yb07Eplv7kakOxsQwttd2AWga+m+0zzRf603Qntmsi/l
         mvFA==
X-Forwarded-Encrypted: i=1; AL+hErFxHsLTDnGApg8n/rJ3dLLs/LO1YMG/4EXfSrhJh3CdXTaJAG15O6Vs6pF0q8tS/0NYOQMw8rmPv8ky@vger.kernel.org
X-Gm-Message-State: APuU4Z8IBchWguMAYySQUlnpTQ6VWI0HuU9KM31euUCnRwFUNZMRVknF
	X+LoAktDbeqfmuKmIihiDPKdthhGNGQ4c11jO8wcBJB50rOM+IQIen3v
X-Gm-Gg: AZFdTZfe8KGCQlCesjETtWWcE00MAxNu9UHQRNBaJYRFGXw3hE7Qv8+oM49w125B9BP
	Ia3MIWOO5kzFVLhj7q1gFRFNgh6FvNqCjrj/BhGhYiactBKPpFqx7ES8vt7sY+1+sZmmhz4Kni/
	fzS8/qHLnrzfnDTgLDVy1Vz9ZdyQKcYaJdjR+folOcb24pzZhTqqosMnaY+Nz/YVsF+JqpbPeWd
	XG+qSFtEqvMN7o7qor4GngslYh6EeFy+HgGeuZ/2JG4QTCT8YqvpU7OitVqjTt8Wi6zk3qC70xH
	1veO3nxTHkpsz+pr6e1m6no7yaEAS+TKIv2VtKbNJwWOHrXAaQVa9pcrFI5KyXZakcL4XsSehYC
	0VKj6cBiVNmFZiHc7+Ji+HI1IifD6jh7f+AJQkj6xrgHqOuFi+56FN94Wou7Dz7FhdPW4aF55gY
	jxuFyMbi6ErMWCx1AQm0yLxFZnXQ/VdA0OHQsReuKnLzmWogu4rzyxd5FSQg81mMtceLRPYPMQm
	0sAurJYQceBdRImMuIGy2Cbrz7byRGouKiaHq7BFMFEJHC7fpDMPcUblVY1mGBL1QGG61+DygXk
	9oYWP19EsgKW+efsftJP8d3+p79ACT1rNN+TABiNIvDuBJz1x8dGY2qize00oTdtc032OWO40Gk
	gTZNLSHNNdtR+A0EIddR7/gzQrANHmqjF2sSeR3hSANY=
X-Received: by 2002:a05:600c:1548:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bb88800013mr711415615e9.6.1796047556103;
        Mon, 30 Nov 2026 06:05:56 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm500595475e9.7.2026.11.30.06.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:05:55 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: wozizhi@huaweicloud.com,
	yukuai@fygo.io,
	linux-kernel@vger.kernel.org
Cc: shuah@kernel.org,
	me@brighamcampbell.com,
	linux-kernel-mentees@lists.linux.dev,
	syzbot+422b372cabfbaa528725@syzkaller.appspotmail.com,
	song@kernel.org,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	neil@brown.name,
	Maciej.Trela@intel.com,
	linux-raid@vger.kernel.org,
	chengzhihao1@huawei.com,
	yangerkun@huawei.com
Subject: Re: [PATCH] md/raid0: don't BUG() on a bio that lands off the end of the array
Date: Mon, 30 Nov 2026 14:05:53 +0000
Message-Id: <20261130140553.8067-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
References: <20260923161729.122240-1-raghunathpalla.0209@gmail.com> <7f55f471-867b-47a9-8f02-f65adaf6cd29@fygo.io> <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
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

On 14/10/2026 07:31, Zizhi Wo wrote:
> We've recently hit the same takeover issue on our side, so this is
> definitely a real problem that still needs fixing.
>
> I noticed the thread has been quiet for a while. If you haven't had the
> bandwidth to follow up, I'd be happy to pick this up and send a patch
> along the lines Yu Kuai suggested.
>
> Please let me know if that works for you, or if someone is already
> working on it so we don't duplicate effort.

Hi Zizhi,

Sorry for the slow reply. I haven't had time to do the level_store()
rework, so please go ahead and take it. Feel free to Cc me and I'll
test it against the syzbot reproducer if that helps.

Thanks,
Palla
