Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544691;
	b=PJHXjGJGdmhOTriqwSFT8zpSbQHTGACRg8qa+WZtdsb8XuUCyv1rTjl2+GewgOiAwQTr
	 qrpvTzae26aAbp0bIUfaFUklkIc3Nz//pR3c5JjSLBLz8KRd4gH62RN05fEDxpXqPfUIU
	 yF7L9EuK3yLXE+KiFhic2sqqHXFjNewKUJ0ZC3rRiCJvsDNPA6G0QGXg+PQjZlNOtdLng
	 for+cKDzXJ4QQVnFrZ/0X+ungF7sRy88vwQYwgCuqfRj6DVc/GFGnnoMbi+lnp5such62
	 JE4aQzKa9lpDBD+ZKM9yYE+avd4Nf+YzjcuwoZ8Z63hJ/Pn09UY9Me7yQiXPtmo+w2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544691;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jf7HGXRmxkev4wTdr4Z2qeNfEdLlUsCZPn3OqNAApdU=;
	b=zOQ7goJ4rMRsRVGkpfHVTZ6ud/kpQyUlM0zKe/PcM0fITVkEDHrNXoHW322qnVMD9foc
	 ZvAGEOGqBL4hxnx+0kNFHyTf3ufShCuGXDUY0/PvBuPdOKKwsMK+B7I7SJxgdDs4hEWSe
	 oc2ICnE20oWLuHIFaSqp5s5PUBHkF2cKeTE3p6NAiKM4WZVuweLGmUZR1s2ieRuCUYz60
	 gqoM+gNumhTv471LLozbcFindMk2zv5f5IM23bHwH3HVs4LdCMqLfXdQmDuSzkJC0dhL3
	 fw4bIJBUvXWzpU99forA/yZAk+JSTuRx4UF8SaHL9BMnp0uC8IbQ+q0NhJpogPCnlKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="m/pAkPoF";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C22AF60A2624;
	Tue, 29 Dec 2026 11:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22AF60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=m/pAkPoF
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id DBCF9C9314; Tue, 29 Dec 2026 20:44:49 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798544689;
	bh=SeqYL8/pa6wQ7gk3WIcR5Vb7e2Fk/9j1YzCH7ZxbtcI=;
	h=From:To:Cc:Subject:Date:From;
	b=m/pAkPoFa7iPT0J0IWlISc7ox0x7g5POXxc8qn90VA1drKBwYZlpM4k1z5J4zeSvO
	 6Z7aFEGkOStEzc9PAPz+7WyT+cYbfF+B98/mdrQRcPx/CGAzz8CGX2h1LQspwTeCpq
	 JBKm6Eyy2Vt2iIifT75uBKoRzUGFi8Q6ToMQCCMaNLUtHQbIfGJjpKu7QHKPHRMCpj
	 cScSkyrmcPBINN1nsk1h2UBZYhmAxvcJHMkwkQTERfuiYUzO1LRXSvmBjdVCxgA+ak
	 16qfnSR9UwXyq8jXxJL6SVmMq4SKA31S6GjWlhoqUkiQIm5sQWMhp7fiAzeXbtMt8C
	 pEqpRLjQMHlRw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: stable@vger.kernel.org
Cc: Zhou Minqiang <zhouminqiang2@huawei.com>,
	Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	linux-raid@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: md/raid10: please take 45c21dacd299 ("fix stale bi_offset in sync_request_write()")
Date: Tue, 29 Dec 2026 20:44:33 +0900
Message-ID: <20261229-raid10-stable-0@snowrabbit.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Could you please queue this commit for the stable trees?

  45c21dacd299 ("md/raid10: fix stale bi_offset in sync_request_write()")

raid10d copies from the wrong place when the resync after a reshape has
to rewrite a block, and it usually oopses in bio_copy_data_iter(). I
see this on 6.18.71 when a RAID10 is grown from 4 to 5 disks while one
disk has unreadable sectors. The commit has Fixes: tags for
cc57858831e3 and d4aa57a1cac3 (5.16), but no Cc: stable.

7.4.y and 7.3.y have bio_reuse(), and the commit applies to 7.4 and 7.3.11
as it is. The older trees do not have it. The patch in this thread is for
6.18.y, 6.12.y, 6.6.y and 6.1.y, and clears the one field instead.

Without the fix I have seen the oops in the same test on 7.4, 7.3.11,
6.18.71, 6.12.123, 6.6.166 and 6.1.196. With it the test ran six times on
each of them without an oops, and the data and the mirrors were right.

Thanks,
Showta Ishizaki
