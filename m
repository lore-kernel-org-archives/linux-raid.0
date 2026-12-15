Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331741;
	b=SUAcNpVxbB0h+xIPpzzw90GZ05dEjT/x2nbKahPBaxxy83CulAaR1o2A0O/FK7RtZJm1
	 sh3cDFHSGg4NreyJz7AAI5tjxyybgq1f79BDESstZWb8pZDQgnUv5elZxKWPt1XwqZyZw
	 E05W1pRbfcTK5zLQpk/h8XFs2VLKujc06xUQ53gB5MKK35ffISV0AIDaKhcywBSGdEut0
	 8EATlgFwsdU3nJtNmE+Y8WzZj3JvZvqBgn3089H/03ZImawhAnftHJ5cvH8f2kN9NUO3T
	 hXi5fR2W7nLQyrytwNNHkDQNiSBkqhDT07WvMQs4eN2DKYqZZtYrdwUmvwsUqUD0uLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331741;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zbxl6vD0Y2pfU5mikPhsFR/p0nFYTIcXEWlerElNFTA=;
	b=YVXa5Kwiz00kYkfwsVeQQAakwAtfR+WPrzMqqEwfcXSVlxT47eW/tEVslYNCxxTP6Is5
	 MENbS27dXzKoHnU+ls2nys3PysSqMp2A3st0Vgh/vocsk981ZjDS+BB6BTgA9x62IaD39
	 C49A91hVabHPVVicLQDkCkg/zbS47nDSkO8F3GQ9+6UdhIyOxo8u3KVCoU/za07EfuemS
	 IB37HA++hoNPv11Y7YFSoM3r7dtpTqdlCTdLvz9+RyIp6aZbg8gBbxiTj3pewBm5c107Z
	 3qMBID9YobJWkgTa249w+EZHlFg6woJqEeJ4rct2fDmc+/wlQ/s1UacdQVC2hu1Jcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YZUD65d9;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5223F606A31D;
	Tue, 15 Dec 2026 10:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5223F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YZUD65d9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331737; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=Zbxl6vD0Y2pfU5mikPhsFR/p0nFYTIcXEWlerElNFTA=;
	b=YZUD65d9l4FmeBhQNUYfKoKvxzSQt0zYlwWZ2opoOYxT7oaWu1LHRZ4PskWaZ3CZO1fvFbDsOuhH/X60TObAd+y517JsiAP+Wi5mcvs470Q28PW7RuW6EF5gOPh7/HJIdqMVkOpUfdxcCueRs9wIXOPJCuGl8IFDBYd/S44mgeI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ2zMg_1797331736;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ2zMg_1797331736 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:48:56 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 01/17] md: cleanup pers->prepare_suspend()
Date: Tue, 15 Dec 2026 18:48:56 +0800
Message-Id: <20261215104856.33557-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270346@kernel.org>
References: <sashiko-outbox-270346@kernel.org>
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

On Tue, 15 Dec 2026 10:02:05 +0000, sashiko-bot@kernel.org wrote:
> Does removing pers->prepare_suspend() here reintroduce the suspend
> deadlock from 868bba54a3bc?

Yes, intentionally. 6.6 lacks the suspend-API rewrite (4717c0287522)
that upstream had before removing this; patch 14 restores the protection
in both mddev_suspend() and __mddev_suspend(). Documented in the cover
letter and the backport note.

Thanks,
Yunye
