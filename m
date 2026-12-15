Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366947;
	b=bafiM2m75ZWbPVn6NfyMWNhw9sebHqCfF0C+KI0mbZwV3tlmyGBx+2HsvzOrRfka+LSq
	 1bdrTQ7+MThjoe7dJdD+i8iHCgNaCJyrj4gOJTJ1VRArbucYZQewms6dRcfgiHGKN5Wy0
	 T8Tqgob4DTJjxNmFWqfAKN52zALzoU+kydXZ1QO/Zaf43bGqlJFZiKFrQowCfX6/7HcC4
	 HNT9E1F1q3yhfpkIv4xHUBOi12xG2xYmGeIut7f6b2Ri2sPb9K2MXgjn8e8ucLxCVHc5u
	 ZC41XVesU2MwofU6WBnEf+Y88U5SZD83B/IMx1DmcMgmcR6iMp8nf5uZcEUcW8c1MVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tLANiCby2hEH4TSe85X/eLnh5jrtfM745sUamylH1C4=;
	b=oILzm6ed/u1kkqoLflrZbXb3C6pbQwbvD3i0c/AVdomryhDIW7XMGI8/Bnov7JemNCsn
	 1IveeiFc6+rchIAMqB7k8H6+tjHAwjKTbHePLxITBUgtB7PbraM/tlQubzWSz3r/avkmd
	 BmWxARBh65weSFlRmQi/lxSH1pE+7Blw8v2D+WF5RG1+5BJAFIEovezgCisTye/ybZsMf
	 aXUP4/TafRvmPcbgLMTpq7swAtwXBWFdJaWzCVT2hsp0IdRH2+nVuA+8bnyvDCasvBHrF
	 COjgyQvVKzccPvixx0upYwhg0IlLoNLgompMiZ01pNyYaSTjN+85ehcr2CJHHHqkw1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUnljjyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143F3606A696;
	Tue, 15 Dec 2026 20:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUnljjyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2631F01564;
	Tue, 15 Dec 2026 20:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366946;
	bh=tLANiCby2hEH4TSe85X/eLnh5jrtfM745sUamylH1C4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mUnljjyHJZHZCPFLeTMLd3I19bIJvFEnci//uviUZVAmjyhmAm0ifRA0PxVCLnjwV
	 2JazsJO/49v47XDGS5d/If6nZVu8GMQPzsssDJaIBIrNdILaaRUi/RdERyWqgrgjqk
	 g8ZP6AHVBzC2wKfchd4ZcB+N0LrXs7GnrIn8SvlEWXbUKMB/rMWrGQHOqRNaYUy/9b
	 bintnLpIqNvJ2ntEU0sHZP0noO98aftTsSuCW5+q+m4v2nhCQB8a7PsCtwF/7+Urjj
	 F97DANznPwmduIzA9qDcwc7vl2siLttdcgsBLeu+vn+KS4t/4wCTevcXDOb+tczPCZ
	 qLlojnxfzXOHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yunye Zhao <yunye.zhao@linux.alibaba.com>
Subject: Re: [PATCH 6.6.y 12/17] dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent with reshape
Date: Tue, 15 Dec 2026 15:35:24 -0500
Message-ID: <2026-12-15-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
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

> -	md_handle_request(mddev, bio);
> +	if (unlikely(!md_handle_request(mddev, bio)))
> +		return DM_MAPIO_REQUEUE;

This regresses dm-raid456 on 6.6. 6.6 lacks 03e792eaf18e ("md: change
the return value type of md_write_start to void"), so md_write_start()
still returns false when the array is suspended while a write waits on
MD_SB_CHANGE_PENDING. With this patch that false goes back to dm as
DM_MAPIO_REQUEUE, and dm_handle_requeue() on 6.6 fails the IO with
BLK_STS_IOERR unless a noflush suspend is in progress.
r5c_disable_writeback_async() after a member disk failure gets there.

The 6.6 version should return false to dm only for STRIPE_WAIT_RESHAPE
and keep the retry when md_write_start() fails. sashiko-bot raised this
one on the list too.

-- 
Thanks,
Sasha
