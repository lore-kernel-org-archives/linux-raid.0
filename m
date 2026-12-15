Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366943;
	b=hb+RKAsNqHhMjEgQiFWVb6sywV/TCzbhJWbZ4f9ks5mDbNeWESLLQrrcCp4Qb/0lOfBb
	 oMo+tYKtrbGs9ChTJfAsAUBJR0VHz6y8rOMxQrb8ek33S/D7y8WBFqtHpCyTkCwJr3CGe
	 82iLYwgGgbTTFnBORFqXpa71enjaib3JN89dL1g366UkgoJC/qvc1/NhLTqtaDcDDo5jR
	 6YCYv2aLv5idtoNLlxZymQWEAL/R92mbLhHLCqWiIi7Q0QiFw66CgU3WX4yHEr2s26F5l
	 h/s8bciuJRMvWRjfArojmK6+khwGIFhTRyPajnNJ+fKs8+oDhPptSWQ856JqJ1e3bNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=egBjZhN9rO+Im7SLu/qZU1oC6hLlUmvc3v/olm2wcVE=;
	b=Hi94VT750yewqEP7r8CbrJu7dMZzy+mINsuCMClyympi4ueCiqriXvDmD7AnmAcQ/+2R
	 1i9m2KCaHzWhcw7i3YRA7uYYGF/h+tg8CoBXdZCMVIfcGTBujjei/AaNRU3t9axs/8o6L
	 uUXa1Pz4kiYkFWk+5HHc9nyh8QUr8OFYN8Gk11zqhON8HqQGkiPxUorgzLoAARLJkS4Ii
	 oqVBiUp0qjmsgFslv4d68/TC+h7PGioJdg6Myx41YyyFNOeo2tWbuQRMx+O5CcJYnD0XK
	 DsSnmCiIe5QGBDlZuDp7DQr2Y9EtnT4hdBOYU7B/W9Y558Ax1bPBOL3VjdZv0KaN9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7psnwRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75067606A327;
	Tue, 15 Dec 2026 20:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7psnwRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827E71F01564;
	Tue, 15 Dec 2026 20:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366943;
	bh=egBjZhN9rO+Im7SLu/qZU1oC6hLlUmvc3v/olm2wcVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7psnwRfpOFIKCuukCMzXsgw4dxt0pg7M8pLgDIOoIBEHUbI2n50qNF9Gl9f+y/gJ
	 DzttGvT+u4XuVfdi30qkbHIhSFBOcg2Fh03QhY4sU3SK3hbv3zq42eb+9yamghkvLS
	 xRVR4EoJEfrUAIickbLGV45v1CXMpJFMM/cl2wes1UOrUkcNHTxH8mui05loJfngQb
	 zdXyPoS1kytOGNQezSM/0wmX6emiAx2bzznS/QUUXWlsw5ADV6N3NRybmM7wA7vo9x
	 yQ5S2Tg20ZgjegIyGcU7RF4HKql4nkgsJVEXtBtlkTAjH9TZ7DKSQ5zsVszZu2XfX2
	 gm4yko8l0W6Kw==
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
Subject: Re: [PATCH 6.6.y 00/17] md/dm-raid: fix reshape/suspend regressions
Date: Tue, 15 Dec 2026 15:35:22 -0500
Message-ID: <2026-12-15-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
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

> 17 patches in upstream order: the fix series plus the 2026 follow-ups
> (suspend wakeup, UAF, dm requeue, stale bi_status).

I can't take the series as is. 05/17 and 12/17 have problems on 6.6,
see my replies to those two. Also:

- 17/17 is tagged as a backport of 661102bb87e4 ("md/raid5: split
  reshape bios before bitmap accounting"), but it has its own subject
  ("md/raid5: clear bio status after waiting for reshape") and takes only
  the bi_status clearing from that commit. Please send it as a
  stable-only patch that says so.

- 6.18 and 6.12 have the same stale BLK_STS_RESOURCE that 17/17 clears,
  and nothing covers it there. I've queued 418b3e64e445 ("md/raid5: Fix
  UAF on IO across the reshape position") for 6.18 and 6.12 and
  97cb8be0fd4c ("dm-raid: only requeue bios when dm is suspending") for
  6.12, but the bi_status fix needs to go to 6.18.y and 6.12.y first.

- Please get an md or dm maintainer's ack on the 6.6 adaptations.

Could you send a v2?

-- 
Thanks,
Sasha
